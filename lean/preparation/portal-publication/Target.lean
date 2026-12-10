import Mathlib

open Matrix
open scoped ComplexOrder

/-- Block positivity means nonnegative expectation on every product vector. -/
def mirroredWitnessBlockPositive {d : ℕ}
    (A : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  ∀ x y : Fin d → ℂ,
    let v : Fin d × Fin d → ℂ := fun ij => x ij.1 * y ij.2
    0 ≤ star v ⬝ᵥ (A *ᵥ v)

/-- A detected state is a density matrix with strictly negative expectation. -/
def mirroredWitnessDetects {d : ℕ}
    (A ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  (ρ.PosSemidef ∧ ρ.trace = 1) ∧ (A * ρ).trace.re < 0

/-- Subtracting any nonzero positive semidefinite matrix from an optimal witness
breaks block positivity. -/
def isOptimalMirroredWitness {d : ℕ}
    (A : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  (A.IsHermitian ∧ mirroredWitnessBlockPositive A ∧ ∃ ρ, mirroredWitnessDetects A ρ) ∧
    ∀ ε : ℝ, 0 < ε →
      ∀ P, P.PosSemidef → P ≠ 0 → ¬ mirroredWitnessBlockPositive (A - (ε : ℂ) • P)

/-- Seong et al., arXiv:2510.06863v2, item 2 in Open problems, in the
equal local dimension formulation with incomparable, overlapping detection sets. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 3 ≤ d →
    ∃ W M : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ,
      isOptimalMirroredWitness W ∧ isOptimalMirroredWitness M ∧
      isOptimalMirroredWitness (W + M) ∧
      (∃ ρ, mirroredWitnessDetects W ρ ∧ ¬ mirroredWitnessDetects M ρ) ∧
      (∃ ρ, mirroredWitnessDetects M ρ ∧ ¬ mirroredWitnessDetects W ρ) ∧
      (∃ ρ, mirroredWitnessDetects W ρ ∧ mirroredWitnessDetects M ρ)
