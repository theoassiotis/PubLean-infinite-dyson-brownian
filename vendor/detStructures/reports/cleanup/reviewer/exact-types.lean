module
import DetStructures
open scoped BigOperators
open DetStructures

-- Each probability proposition is expanded, including summability and normalization.
example {ι α : Type*} {w : ι → ℝ} {K : ι → α → ℝ}
    (hw : (∀ i, 0 ≤ w i) ∧ Summable w ∧ ∑' i, w i = 1)
    (hK : ∀ i, (∀ a, 0 ≤ K i a) ∧ Summable (K i) ∧ ∑' a, K i a = 1) :
    (∀ a, 0 ≤ ∑' i, w i * K i a) ∧
      Summable (fun a => ∑' i, w i * K i a) ∧
      ∑' a, (∑' i, w i * K i a) = 1 :=
  countingProbability_mixture hw hK

example {α : Type*} {p q r : α → α → ℝ}
    (hp : ∀ a, (∀ b, 0 ≤ p a b) ∧ Summable (p a) ∧ ∑' b, p a b = 1)
    (hq : ∀ a, (∀ b, 0 ≤ q a b) ∧ Summable (q a) ∧ ∑' b, q a b = 1)
    (hr : ∀ a, (∀ b, 0 ≤ r a b) ∧ Summable (r a) ∧ ∑' b, r a b = 1)
    (a b : α) :
    (∑' c, (∑' d, p a d * q d c) * r c b) =
      ∑' d, p a d * (∑' c, q d c * r c b) :=
  stochastic_matrix_assoc hp hq hr a b

example {α β γ δ : Type*} {p : α → β → ℝ} {q : β → γ → ℝ} {r : γ → δ → ℝ}
    (hp : ∀ a, (∀ b, 0 ≤ p a b) ∧ Summable (p a) ∧ ∑' b, p a b = 1)
    (hq : ∀ a, (∀ b, 0 ≤ q a b) ∧ Summable (q a) ∧ ∑' b, q a b = 1)
    (hr : ∀ a, (∀ b, 0 ≤ r a b) ∧ Summable (r a) ∧ ∑' b, r a b = 1)
    (a : α) (b : δ) :
    (∑' c, (∑' d, p a d * q d c) * r c b) =
      ∑' d, p a d * (∑' c, q d c * r c b) :=
  counting_matrix_assoc hp hq hr a b

example {α ι : Type*} {q : α → α → ℝ} {w : ι → ℝ} {r : ι → α → α → ℝ}
    (hq : ∀ a, (∀ b, 0 ≤ q a b) ∧ Summable (q a) ∧ ∑' b, q a b = 1)
    (hw : (∀ i, 0 ≤ w i) ∧ Summable w ∧ ∑' i, w i = 1)
    (hr : ∀ i a, (∀ b, 0 ≤ r i a b) ∧ Summable (r i a) ∧ ∑' b, r i a b = 1)
    (a b : α) :
    (∑' c, q a c * (∑' i, w i * r i c b)) =
      ∑' i, w i * (∑' c, q a c * r i c b) :=
  counting_mixture_comp_right hq hw hr a b

example {ι α : Type*} {w : ι → ℝ} {K : ι → α → ℝ}
    (hw : (∀ i, 0 ≤ w i) ∧ Summable w ∧ ∑' i, w i = 1)
    (hK : ∀ i, (∀ a, 0 ≤ K i a) ∧ Summable (K i) ∧ ∑' a, K i a = 1) :
    (∀ p : α × ι, 0 ≤ w p.2 * K p.2 p.1) ∧
      Summable (fun p : α × ι => w p.2 * K p.2 p.1) ∧
      ∑' p : α × ι, w p.2 * K p.2 p.1 = 1 :=
  countingProbability_joint hw hK

#print axioms DetStructures.countingProbability_mixture
#print axioms DetStructures.stochastic_matrix_assoc
#print axioms DetStructures.counting_matrix_assoc
#print axioms DetStructures.counting_mixture_comp_right
#print axioms DetStructures.countingProbability_joint
