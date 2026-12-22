import Mathlib.Data.Matrix.Basic
import Mathlib.Analysis.Real.Sqrt
def Audit10c (k : ℕ) : Prop :=
  ∀ n : ℕ, 0 < n → ∀ A : Matrix (Fin n) (Fin n) ℝ,
    (∀ i j, -1 ≤ A i j ∧ A i j ≤ 1) →
    ∃ x : Fin n → ℝ, (∀ j, x j = -1 ∨ x j = 1) ∧
      ∀ i, |∑ j, A i j * x j| ≤ ((k : ℝ) / 100000000) * Real.sqrt n
