# Verification report

This report covers the mathematical snapshot described in
[verification/source.json](verification/source.json), with the scope of
Theorems A and B of Assiotis and Li, arXiv:2609.26386v1.
[Mathematical correspondence](CORRESPONDENCE.md)

## Preserved verification evidence · 5 December 2026

The historical ordinary build passed 5,040 jobs with exit 0 on Linux x86-64,
Lean 4.35.0, compiler `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, and Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`. That build used artifacts from the
same fixed proof and dependency revisions. The historical cold source rebuild
was stopped with exit 143 after the ordinary build and Comparator had passed.
It is recorded as incomplete.

Both sandboxed Comparator runs returned exit 0. The default run confirmed
agreement of the two challenge statements with their solutions, permitted
axioms and Lean kernel acceptance. The supplementary run also accepted both
proofs with Lean paranoid, lean4lean, nanoda, con-leche and con-ron, followed by
Lean's default kernel. The complete checking script returned exit 0. The historical build emitted
195 distinct warning lines, matching its earlier build evidence.
The endpoint axiom reports list exactly `propext`, `Classical.choice` and
`Quot.sound` for each production theorem.
[Comparator evidence](verification/evidence/historical-comparator.txt) ·
[Kernel evidence](verification/evidence/historical-kernels.txt) ·
[Axiom evidence](verification/evidence/historical-axioms.txt)

The initial sandbox launcher probe failed while setting up its UID namespace.
The successful runs used an executor supporting user namespaces and a
Bubblewrap adapter adding an isolated mount for /run before the usual sandbox
mounts. The adapter preserves the remaining filesystem and network restrictions.
This launcher qualification is separate from the successful theorem verdicts.

The evidence files contain selected historical output. Source mappings and
hashes bind the mathematical inputs, defining modules, Comparator statements
and configurations to this package. Companion dependencies are now supplied
as source under `vendor/` with their original import paths. Comparator files
use a source-directory setting to retain their module names.
The preserved verdicts apply to the historical inputs through this source
correspondence.
[Evidence provenance](verification/evidence/provenance.json) ·
[Earlier exact proof-closure replay](verification/evidence/historical-proof-replay.txt)

## Packaged source checks · 6 December 2026

The lightweight checks cover source preservation, local dependency completeness,
file inventory and hashes, documentation links and public content.
Executable Lean content is compared with the historical source using lexical
handling of strings and nested comments.

A fresh clean build, Comparator invocation and independent kernel replay of
this packaged snapshot have not been performed. The preserved historical
verdicts and the source checks have their respective scopes stated above.
Reproduction commands and requirements are in
[VERIFICATION.md](VERIFICATION.md).

The completed source checks cover 2,020 Lean files. All 2,019 copied mathematical and Comparator source files preserve their executable token sequences. The additional file is the unchanged endpoint consumer in `verification/Check.lean`. The import inventory resolves every bundled mathematical import. All 14 dependency entries are supplied either by the five bundled packages or by the nine pinned public packages. The source checker validates both expanded result signatures and exactly two designated challenge placeholders.
