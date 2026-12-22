import Spencer.Harmonic.Strip

/-!
# Parameters for the S1130 rounding table

The available unnormalized resource is 1.13 + .75. Only the margin scale
depends on the physical curvature constant γ.
-/
noncomputable section
open Real Set
namespace Spencer.Harmonic.S1130

def Q (t : ℝ) :=
  if t ≤ 5.5 then 0.3964*t^2 + 0.1983*t + (-0.786)
  else (0.3964*(5.5:ℝ)^2 + 0.1983*5.5 + (-0.786)) + 4.32544*(t-5.5)

def rule (γ : ℝ) : Rule where
  A := 0.277
  μ := 0.702
  α := √(γ/0.75)
  s := 0.75
  t₀ := 1.42
  V := fun x => 1+x*(0.607+x*(0.643+x*0.001))
  ell := fun x => 0.5+x*(-0.356+x*(-0.079+x*0.105))
  ρ := fun x => (1-x)*((1+x)*(0.295-0.0197*x*x)/(1.13+0.75))
  Q := Q

lemma quadratic {t : ℝ} (ht : t ≤ 5.5) :
    Q t = 0.3964*t^2+0.1983*t+(-0.786) := if_pos ht

lemma tail {t : ℝ} (ht : 5.5 ≤ t) :
    Q t = Q 5.5 + 4.32544*(t-5.5) := by
  rcases ht.eq_or_lt with he | he
  · rw [← he]; ring
  · rw [Q, if_neg (not_le.mpr he), quadratic le_rfl]

end Spencer.Harmonic.S1130
