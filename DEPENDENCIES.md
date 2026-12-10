# Dependencies

The toolchain is Lean 4.35.0. Mathlib is fixed at `56a005855ea17e0b0958f73ec801ae140b0a1679`. The external packages and exact public revisions are listed in [verification/source.json](verification/source.json) and the Lake manifests.

Five companion libraries are included as source.

| Local package | Mathematical use |
| --- | --- |
| `vendor/laguerrePilot` | Gaussian projective extension, finite-dimensional stochastic calculus and continuous stochastic integrals |
| `vendor/matrixBougerol` | Finite-driver products, Picard construction, square-integrable martingale limits and localization |
| `vendor/cauchyMoments` | Hermitian matrix measures, Gaussian spectral identification and beta integrals |
| `vendor/leanInterlacingDiffusions` | Finite Dyson kernels, Gaussian transitions and backward Itô formulas |
| `vendor/detStructures` | Finite determinant and marked-kernel identities |

Each companion is a Lake path dependency. Its transitive companion inputs resolve to sibling directories under `vendor/`. Public dependencies retain their exact Git revisions. Namespace names and imports in the mathematical source are preserved. The scalar Wiener construction also includes the local `InfiniteDyson.Wiener` modules, and the canonical-function and configuration arguments are part of `InfiniteDyson/`.

Build with `lake build`. The default target is `InfiniteDyson`. The Comparator target uses `srcDir = "comparators"` while preserving the modules `Comparator.Challenge` and `Comparator.Solution`. [Lake configuration](lakefile.toml) · [Licensing](THIRD_PARTY_NOTICES.md)
