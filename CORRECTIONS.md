# Corrections and mathematical differences

This document concerns *Infinite-dimensional Dyson Brownian motion(s)*,
arXiv:2609.26386v1. The comparison found no printed correction required for
Theorems A and B. The entries describe equivalent representations, alternative
proofs and limits of scope. [Paper](https://arxiv.org/pdf/2609.26386v1) ·
[Complete correspondence](CORRESPONDENCE.md)

| ID | Paper location | Kind |
|---|---|---|
| D1 | Definition 2.2 and Remark 2.3, pp. 11–12 | Continuous-path law representation |
| D2 | Proposition 4.9 and Corollary 4.10, p. 34 | Alternative proof of the required moment bound |
| D3 | Lemma 5.10, (5.25), p. 44 | Total logarithm and exceptional-point scope |
| D4 | Proposition 6.23 and (6.21), p. 66 | Alternative separated-density estimate |
| D5 | §8.1, Definition 8.6 and (8.3), pp. 81–83 | Equivalent gap indexing |
| D6 | Propositions 8.24–8.25, pp. 102–105 | Limitation of stochastic-equation scope |

## D1. Continuous-path laws

The source uses continuous versions. `ContinuousVersion` specifies a
probability law on continuous paths, the deterministic initial state and the
positive-time finite-dimensional distributions. Compact-open convergence is
locally uniform vague convergence. Evaluation on a countable dense time set
identifies a continuous path. Adding any fixed time to that set identifies its
evaluation almost surely. `ContinuousVersion.unique_path_law` gives the
corresponding law uniqueness.
[ConfigurationPathWeakIdentification.lean](InfiniteDyson/ConfigurationPathWeakIdentification.lean)

The standalone same-probability-space modification theorem and the source's
named weighted metric are outside the exported scope. Theorem A(iii) uses the
continuous-path law formulation.

## D2. Infinite even-moment bounds

Proposition 4.9 prints an infinite reduced Brownian-series identity and its
absolute convergence. The formalisation obtains the required even-moment upper
bounds using the finite identities and a weak-limit lower bound for nonnegative
statistics. `TheoremAConstruction.uniform_linearStatistic_evenMoment` gives
the bound needed in Corollary 4.10 and the path tightness argument.
[InfiniteLinearStatisticMoments.lean](InfiniteDyson/InfiniteLinearStatisticMoments.lean)

This establishes the moment consequence used by A(iii). The full infinite
Brownian-series identity remains outside the proved scope.

## D3. The phase at a polynomial zero

The paper assigns the phase value −∞ at the logarithmic singularity. Lean's
total real logarithm has `Real.log 0 = 0`. The vertical-phase estimate
`ae_denseSaddleVerticalPhase_quadratic_gap` holds almost everywhere, and its
pointwise variants cover non-source points. The possible singleton where the
polynomial vanishes requires an extended-real bridge for the literal
all-point source formulation. Removing that singleton preserves the contour
integrals used by the main theorem.
[DenseSaddleVerticalPhasePairs.lean](InfiniteDyson/DenseSaddleVerticalPhasePairs.lean)

The formalisation covers the integral estimate used in A(iv).
The literal pointwise extended-real statement of Lemma 5.10 is partial.

## D4. Separated initial configurations

Proposition 6.23 uses a Gaussian-type bound for the regularized product and a
packing estimate for shifted centres. The formalisation proves its required
endpoint using an arbitrarily small Gaussian type and a fixed-radius packing
bound. The sharper logarithmic rate displayed in (6.21) is outside the
exported product estimate. The proved estimates imply the uniform one-point
bound for natural separated configurations.
[RestartSpacedProducts.lean](InfiniteDyson/RestartSpacedProducts.lean) ·
[RestartSpacedPacking.lean](InfiniteDyson/RestartSpacedPacking.lean) ·
[RestartSpacedNaturalDensity.lean](InfiniteDyson/RestartSpacedNaturalDensity.lean)

This alternative supplies the separated-class restart in Theorem A(iv).

## D5. Open intervals in the gap drift

The printed range `1 < |i|` agrees with Definition 8.6's open interval.
For the gap at `v=j+1/2`, offset `r≥2` corresponds to exterior particle `j+r`,
and offset `r≤−2` corresponds to `j+r+1`. The open interval contains exactly
`|r|−1` gaps, so offsets `±2` include the nearest exterior particles.
Each reciprocal difference is `g_j/(D(D+g_j))`. The two index maps cover every
exterior particle once. For unit gaps, each side telescopes to 1, giving drift
zero. `tsaiGapCompressionTerm_realGaps` and
`RegularGaps.absoluteAdjacentGapDrift_eq_infiniteGapDrift` implement the bridge.
[TsaiGapCompression.lean](InfiniteDyson/TsaiGapCompression.lean) ·
[AbsoluteGapDriftCompatibility.lean](InfiniteDyson/AbsoluteGapDriftCompatibility.lean)

This is an equivalent formulation of the printed formula and requires no
change to Theorem B.

## D6. Upper-half-plane equation and covariations

`BurgersEquation` and `HasStieltjesBrackets` give the upper-half-plane
analytic stochastic equation and both covariations cited by Theorem B.
The separate stopped continuation on the full pole-free domain in
Proposition 8.24 and the pole-recovery converse in Proposition 8.25 are
outside the implemented scope. The fixed-spectral stopped moment estimates
suffice for the martingale passage used here. The stronger compact
spectral/time supremum bound in Lemma 8.23 is also outside its exported scope.
[Stieltjes.lean](InfiniteDyson/Stieltjes.lean) ·
[BurgersFromCoupledLimit.lean](InfiniteDyson/BurgersFromCoupledLimit.lean) ·
[StieltjesStoppedMoments.lean](InfiniteDyson/StieltjesStoppedMoments.lean)

These limitations concern standalone auxiliary assertions. Theorem B includes
the stated stochastic equation and covariations at its full scope.
