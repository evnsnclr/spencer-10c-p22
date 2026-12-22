import Spencer.Empirical.P22Final
open Spencer
example : Problem10c.C ≤ (269668845 : ℝ) / 100000000 := Empirical.A269673.P22.upper
theorem all_real (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (ha : ∀ i j, |A i j| ≤ 1) :
    ∃ ε : Fin n → ℝ, (∀ j, ε j = 1 ∨ ε j = -1) ∧
      ∀ i, |∑ j, A i j * ε j| ≤ (269668845/100000000)*Real.sqrt n := by
  obtain ⟨x,hx,h⟩ := Problem10c.least.1 n A ha
  exact ⟨x,hx,fun i => (h i).trans (mul_le_mul_of_nonneg_right
    Empirical.A269673.P22.upper (Real.sqrt_nonneg n))⟩
#print axioms Spencer.Empirical.A269673.P22.upper
#print axioms all_real
