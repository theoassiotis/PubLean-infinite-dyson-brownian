# Verification

The source and inventory checker requires Python 3.11 or later.

```sh
python3 verification/check.py
bash scripts/verify.sh
```

The Python checker validates the file inventory, source hashes, dependency
arrangement, declaration ledger and placement of the two intentional
Comparator challenge placeholders. The verification script compiles the library, checks the main-result types
through `verification/Check.lean`, prints their axiom dependencies, and runs
the default sandboxed Comparator. The permitted foundational axioms
are `propext`, `Classical.choice` and `Quot.sound`.

On Linux with the pinned Lean toolchain, Git and Bubblewrap supporting user
namespaces, run the main-result Comparator using

```sh
bash scripts/verify-comparator.sh
bash scripts/verify-comparator.sh --independent
```

The challenges and solutions retain module names `Comparator.Challenge` and
`Comparator.Solution` under `comparators/`. The challenge imports the six
statement and definition modules through `InfiniteDyson.TheoremA` and
`InfiniteDyson.Stieltjes`. Their bodies specify the mathematical objects and
conclusions. The solution imports the proof endpoints and uses their exported
theorems.

Comparator builds and exports both modules in its supported Bubblewrap
sandbox, compares the statements and reachable definitions, checks the
permitted axioms and asks Lean's kernel to accept the solution export.
The independent run also invokes the pinned toolchain's Lean paranoid,
lean4lean, nanoda, con-leche and con-ron checkers.
The wrapper fails if the required sandbox cannot be established.

The snapshot ledger is in [verification/source.json](verification/source.json),
and declaration coverage is in
[verification/statements.json](verification/statements.json).
[VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) distinguishes preserved
historical results from checks completed on the packaged source.
