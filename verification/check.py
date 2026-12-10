"""Validate the Dyson source snapshot and its reproducible verification interfaces."""

from pathlib import Path
import argparse
import hashlib
import json
import re
import tomllib
from urllib.parse import unquote
from lean_lex import spans, tokens, token_hash, self_test

if not __debug__:
    raise SystemExit('Run Python without optimization so all source checks execute.')
ROOT = Path(__file__).resolve().parents[1]
ALLOWED_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
EXPECTED_NAMES = {'DysonComparator.theoremA', 'DysonComparator.theoremB'}
EXCLUDED = {'.lake', '.git', '__pycache__'}


def load(path):
    return json.loads((ROOT / path).read_text(encoding='utf-8'))


def payload():
    return {p.relative_to(ROOT).as_posix(): p for p in ROOT.rglob('*')
            if p.is_file() and not any(part in EXCLUDED for part in p.relative_to(ROOT).parts)}


def signatures(challenge, statement):
    expected = tokens(statement['signature'])
    name = statement['declaration'].rsplit('.', 1)[-1]
    actual = tokens(challenge)
    starts = [i for i in range(len(actual) - 1)
              if actual[i] == ('identifier', 'theorem') and actual[i + 1] == ('identifier', name)]
    assert len(starts) == 1, name
    start = starts[0]
    assert actual[start:start + len(expected)] == expected, name
    assert token_hash(statement['signature']) == statement['signature_token_sha256'], name
    assert actual[start + len(expected):start + len(expected) + 2] == [('symbol', ':'), ('symbol', '=')], name


def validate():
    self_test()
    expected = {}
    for line in (ROOT / 'verification/files.sha256').read_text(encoding='utf-8').splitlines():
        digest, name = line.split('  ', 1)
        assert re.fullmatch('[0-9a-f]{64}', digest), name
        path = ROOT / name
        assert path.resolve().is_relative_to(ROOT) and path.is_file() and not path.is_symlink(), name
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, name
        assert name not in expected, name
        expected[name] = digest
    files = payload()
    assert set(files) == set(expected) | {'verification/files.sha256'}, sorted(set(files) ^ (set(expected) | {'verification/files.sha256'}))
    assert not (ROOT / '.github').exists(), 'Unexpected automation directory'
    assert not any(p.is_symlink() for p in ROOT.rglob('*')
                   if not any(part in EXCLUDED for part in p.relative_to(ROOT).parts)), 'Unexpected symbolic link'
    lean_sources = load('verification/lean-sources.json')
    assert set(lean_sources) == {name for name in files if name.endswith('.lean')}
    holes = []
    modules = set()
    for rel, info in lean_sources.items():
        text = (ROOT / rel).read_text(encoding='utf-8')
        assert token_hash(text) == info['executable_token_sha256'], rel
        path = Path(rel)
        parts = path.parts
        if parts[0] == 'vendor':
            module = '.'.join(parts[2:])[:-5]
        elif parts[0] == 'comparators':
            module = '.'.join(parts[1:])[:-5]
        else:
            module = '.'.join(parts)[:-5]
        modules.add(module)
        for kind, word in spans(text):
            if kind == 'identifier' and word in {'sorry', 'sorryAx', 'admit', 'axiom'}:
                holes.append((rel, word))
    assert holes == [('comparators/Comparator/Challenge.lean', 'sorry')] * 2, holes
    public_prefixes = {'Mathlib', 'Lean', 'Init', 'Lake', 'Std', 'Batteries', 'Aesop', 'Qq',
                       'Plausible', 'ProofWidgets', 'LeanSearchClient', 'ImportGraph', 'Cli'}
    for rel in lean_sources:
        code = ''.join(' ' if kind == 'comment' else text
                       for kind, text in spans((ROOT / rel).read_text(encoding='utf-8')))
        for module in re.findall(r'(?m)^\s*(?:(?:public|private|meta)\s+)*import\s+(?:all\s+)?([\w.]+)', code):
            assert module in modules or module.split('.')[0] in public_prefixes, (rel, module)
    root_lock = load('lake-manifest.json')
    public_pins = {p['name']: p['rev'] for p in root_lock['packages'] if p['type'] == 'git'}
    for manifest in [ROOT / 'lake-manifest.json', *sorted((ROOT / 'vendor').glob('*/lake-manifest.json'))]:
        lock = json.loads(manifest.read_text())
        for package in lock['packages']:
            if package['type'] == 'git':
                assert re.fullmatch('[0-9a-f]{40}', package['rev']), package
                assert re.match(r'https://github.com/(?:leanprover|leanprover-community)/', package['url']), package
                assert public_pins[package['name']] == package['rev'], package
            else:
                assert package['type'] == 'path', package
                target = (manifest.parent / package['dir']).resolve()
                assert target.is_relative_to(ROOT / 'vendor') and (target / 'lakefile.toml').is_file(), package
        config = tomllib.loads((manifest.parent / 'lakefile.toml').read_text())
        by_name = {p['name']: p for p in lock['packages']}
        for require in config.get('require', []):
            package = by_name[require['name']]
            if 'path' in require:
                assert (manifest.parent / require['path']).resolve() == (manifest.parent / package['dir']).resolve(), require
            else:
                assert require['rev'] == package['rev'] and require['git'] == package['url'], require
    source = load('verification/source.json')
    assert source['lean'] == (ROOT / 'lean-toolchain').read_text().strip()
    assert {p['name']: p['rev'] for p in source['external_packages']} == public_pins
    ledger = load('verification/statements.json')
    assert {s['declaration'] for s in ledger['statements']} == EXPECTED_NAMES
    config = load('comparators/comparator.json')
    assert set(config['theorem_names']) == EXPECTED_NAMES
    assert set(config['permitted_axioms']) == ALLOWED_AXIOMS
    assert not config.get('definition_names', [])
    assert config['challenge_module'] == 'Comparator.Challenge'
    assert config['solution_module'] == 'Comparator.Solution'
    challenge = (ROOT / 'comparators/Comparator/Challenge.lean').read_text()
    solution = (ROOT / 'comparators/Comparator/Solution.lean').read_text()
    for statement in ledger['statements']:
        signatures(challenge, statement)
        signatures(solution, statement)
    for name, path in files.items():
        if path.suffix == '.md':
            for target in re.findall(r'\]\(([^)]+)\)', path.read_text()):
                if re.match(r'[A-Za-z][A-Za-z0-9+.-]*:', target):
                    continue
                file_part = unquote(target.split('#', 1)[0])
                if file_part:
                    assert (path.parent / file_part).resolve().is_relative_to(ROOT), (name, target)
                    assert (path.parent / file_part).exists(), (name, target)
    print(f'Source snapshot: {len(expected)} files checked.')
    print(f'Lean source contracts: {len(lean_sources)}.')
    print('Bundled dependency completeness, exact public pins and documentation links checked.')
    print('Two theorem signatures and isolated challenge placeholders checked.')


def axiom_log(path):
    text = Path(path).read_text(encoding='utf-8')
    reports = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text, re.S)
    required = {'InfiniteDyson.theoremA', 'InfiniteDyson.theoremB'}
    found = set()
    for name, raw in reports:
        axioms = {word.strip() for word in raw.split(',') if word.strip()}
        assert axioms <= ALLOWED_AXIOMS, (name, axioms)
        found.add(name)
    assert required <= found, ('Missing axiom reports', sorted(required - found))
    print('Required transitive axiom reports use only permitted axioms.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--lightweight', action='store_true', help='Validate source files without invoking Lean.')
    parser.add_argument('--axiom-log')
    options = parser.parse_args()
    validate()
    if options.axiom_log:
        axiom_log(options.axiom_log)
