module

public import InfiniteDyson.TheoremA
public import InfiniteDyson.Stieltjes
import InfiniteDyson.DenseWegnerRotationProof
import InfiniteDyson.TsaiTheoremB

@[expose] public section

open Filter InfiniteDyson MeasureTheory Set
open scoped BigOperators BoundedContinuousFunction ENNReal Topology

namespace DysonComparator

universe u

theorem theoremA :
    ∃ Xi : DysonFamily,
    (∀ b : ℝ, 0 < b → ∀ v : ExtendedInitial b,
        Determinantal v.times (Xi b v) (extendedKernel v) ∧
        (∀ Q, Determinantal v.times Q (extendedKernel v) → SameLawOn v.times Q (Xi b v)) ∧
        (∃ ξ : ℕ → Configuration, ∃ P : ℕ → ConfigurationLaw,
          (∀ N, FiniteDysonLaw (ξ N) (P N)) ∧ MarginalsConverge atTop v.times P (Xi b v)) ∧
        ∀ u : ℕ → ExtendedInitial b, ExtendedInitial.Converges u v →
          KernelConvergesAtTimes u v ∧ MarginalsConverge atTop v.times (fun N => Xi b (u N)) (Xi b v)) ∧
    (∀ b : ℝ, 0 < b → ∀ v : ExtendedInitial b,
        PushLaw (Xi b (v.withScalars 0 0 (le_refl 0)))
          (fun t => t / (1 - v.gamma2 * t))
          (fun t x => (1 - v.gamma2 * t) * x - v.gamma1 * t) (Xi b v) v.times) ∧
    (∀ (b : ℝ) (v : ExtendedInitial b) (u : ℕ → ExtendedInitial b)
        (ξ : Configuration) (ξN : ℕ → Configuration) (r : ℕ → ℝ),
        (∀ N, (ξN N).Simple ∧ (ξN N).Cutoff b ∧ squareTail (ξN N) b < ⊤ ∧
          (u N).IsEmbedding (ξN N).mass (r N)) →
        ExtendedInitial.Converges u v → v.rootMeasure = ξ.mass → ξ.Simple → ξ.Infinite →
        UniformSquareSeparation ξN →
        v.gamma2 = 0 ∧ ∃ Q : ConfigurationPathLaw, ∃ QN : ℕ → ConfigurationPathLaw,
          ContinuousVersion (Xi b v) Q ξ ∧
          (∀ N, ContinuousVersion (Xi b (u N)) (QN N) (ξN N)) ∧
          WeakLimit atTop QN Q) ∧
    (∀ (ξ : Configuration) (b : ℝ) (v : ExtendedInitial b),
        NaturalData ξ v → SymmetricSpaced ξ ∨ SymmetricLocalCounts ξ →
        RestartProperty Xi (Xi b v) ξ) ∧
    (∀ (ξ : Configuration) (ε : Bool) (a : ℕ → ℝ) (q c : ℝ),
        PowerCounting a q c → ξ.mass = symmetricRootMeasure ε a →
        (∃ b : ℝ, ∃ v : ExtendedInitial b, NaturalData ξ v) ∧
        ∀ (b : ℝ) (v : ExtendedInitial b), NaturalData ξ v →
          (∀ᶠ T : ℝ in atTop, IsGreatest {n : ℕ | 1 ≤ n ∧ a n ^ 2 ≤ T * (n : ℝ)}
            (criticalIndex a T)) ∧
          ∃ sine : ConfigurationLaw, ∃ scaled : ℝ → ConfigurationLaw,
            Determinantal univ sine (sineKernel (sineDensity q)) ∧ Stationary sine ∧
            (∀ᶠ T : ℝ in atTop, IsProbabilityMeasure (scaled T) ∧
              PushLaw (Xi b v) (fun t => T + sigma a T ^ 2 * t)
                (fun _ x => x / sigma a T) (scaled T) {t | 0 < T + sigma a T ^ 2 * t}) ∧
            MarginalsConverge atTop univ scaled sine ∧
            TendstoLocallyUniformly (fun T (p : (ℝ × ℝ) × (ℝ × ℝ)) =>
              longTimeKernel v a T p.1.1 p.1.2 p.2.1 p.2.2 -
                sineKernel (sineDensity q) p.1.1 p.1.2 p.2.1 p.2.2)
              (fun _ => 0) atTop) :=
  InfiniteDyson.theoremA

theorem theoremB :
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
        BurgersEquation P F β γ X U :=
  InfiniteDyson.theoremB

end DysonComparator
