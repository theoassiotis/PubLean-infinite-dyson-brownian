module

import InfiniteDyson

open Filter InfiniteDyson MeasureTheory
open scoped Topology

universe u

example :
    ∃ X : DysonFamily, TheoremAConstruction X ∧ TheoremAAffine X ∧
      TheoremAPaths X ∧ TheoremAMarkov X ∧ TheoremARelaxation X :=
  theoremA

#check TheoremB
#check @ExtendedInitial.canonical
#check @FiniteDysonLaw
#check @RegularDysonSolution
#check @BurgersEquation
#check @HasStieltjesBrackets

#print axioms TheoremA
#print axioms TheoremB

example :
    ∀ {Ω : Type u} [m : MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
      (F : Filtration Time m) (B : Particles Ω) (β κ ρ p : ℝ)
      (x : ℤ → ℝ) (a : ℕ → FiniteRow) (b reciprocalLimit : ℝ),
      1 ≤ β → 0 < κ → κ < 1 → 0 < ρ → 1 < p → BrownianFamily P F B →
      RegularGaps κ ρ p (realGaps x) → RegularApproximation κ ρ p a x →
      AdmissibleLabelCutoff b a x →
      Tendsto (fun N => (a N).reciprocal b) atTop (𝓝 reciprocalLimit) →
      let γ := reciprocalLimit - limUnder atTop (labelReciprocal b x)
      (∀ b', AdmissibleLabelCutoff b' a x → HasReciprocalDiscrepancy b' a x γ) ∧
      (∃ XN : ℕ → Particles Ω, ∀ N,
        FiniteDysonSolution P F B β (a N).labels (a N).positions (XN N) ∧ StrongFor P B (XN N)) ∧
      ∃ X : Particles Ω, ∃ U : Time → Ω → ℂ → ℂ,
        RegularDysonSolution P F B β κ ρ p γ x X ∧ StrongFor P B X ∧
        (∀ Y : Particles Ω, RegularDysonSolution P F B β κ ρ p γ x Y →
          ∀ᵐ ω ∂P, ∀ i t, Y i t ω = X i t ω) ∧
        (∀ XN : ℕ → Particles Ω, (∀ N,
          FiniteDysonSolution P F B β (a N).labels (a N).positions (XN N)) →
          CoupledLimit P a XN X γ) ∧
        BurgersEquation P F β γ X U := theoremB


#print axioms theoremA
#print axioms theoremB
