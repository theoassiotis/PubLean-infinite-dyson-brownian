# Infinite-dimensional Dyson Brownian motion(s)

A Lean formalisation of Theorems A and B of Assiotis and Li,
*Infinite-dimensional Dyson Brownian motion(s)*, arXiv:2609.26386v1.
[Paper](https://arxiv.org/abs/2609.26386v1)

At β = 2, Theorem A constructs determinantal processes from extended initial
data and proves continuity of their kernels and finite-dimensional laws. Its
further clauses give an affine relation, continuous path laws under square
separation, Markov restart on two symmetric classes, and relaxation to the
extended Sine process under power counting. For β ≥ 1, Theorem B proves
convergence on a common Brownian space to a strong regular solution,
uniqueness within the regular class, and the Stieltjes-transform stochastic
Burgers equation with its two covariations.

The main declarations are `InfiniteDyson.theoremA` and `InfiniteDyson.theoremB`.
Their specifications are `InfiniteDyson.TheoremA` and `InfiniteDyson.TheoremB`.
Both proofs discharge the mathematical inputs used in their construction.
[CORRESPONDENCE.md](CORRESPONDENCE.md) gives the hypotheses, conventions and
limits of coverage. [CORRECTIONS.md](CORRECTIONS.md) records alternative proofs
and mathematical differences.

## Build

Install [Lean using elan](https://github.com/leanprover/elan).
The toolchain and public dependencies are pinned in `lean-toolchain` and
`lake-manifest.json`.

```sh
lake exe cache get
lake build
```

The companion mathematical source is included under `vendor/` as local Lake
dependencies. [DEPENDENCIES.md](DEPENDENCIES.md) describes the arrangement.

## Verify

With Python 3.11 or later, run

```sh
python3 verification/check.py
bash scripts/verify.sh
```

On Linux with Bubblewrap supporting user namespaces, run

```sh
bash scripts/verify-comparator.sh
bash scripts/verify-comparator.sh --independent
```

The two Comparator challenges specify the main results and contain deliberate
proof placeholders. The matching solutions use the exported proofs.
[VERIFICATION.md](VERIFICATION.md) describes the checks and requirements.
[VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) records the historical evidence
and the checks completed on the packaged source.

## Licence

This project is licensed under the [Apache License 2.0](LICENSE).
Included third-party source retains its applicable licences and notices.
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) identifies those materials.

[Citation](CITATION.cff) · [Mathematical references](REFERENCES.md)
