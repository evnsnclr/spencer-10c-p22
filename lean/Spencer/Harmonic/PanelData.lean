import Spencer.Harmonic.Data

/-!
# Finite tests for the selectors
Each panel uses the same list of strips at both ends. The quantity h
at an end can be rounded down after deducting the interpolation error.
-/
noncomputable section
open Set Real
namespace Spencer.Harmonic

def sin13 (y : ℝ) :=
  y * (1-y^2*(1-y^2*(1-y^2*(1-y^2*(1-y^2*(1-y^2/156)/110)/72)/42)/20)/6)

def cosCap (i : ℕ) :=
  let y := (11:ℝ) * (i+1) / (14*128)
  if y ≤ 1.57 then 2 * (sin13 y)^2 else 2

def Sharp (K L η : ℝ) : Prop :=
  ∀ i : ℕ, 1 ≤ i → i ≤ 256 →
    let w := (i:ℝ)/128
    η*cosCap i ≤ 1 - exp (-(K*w + L*w^2))

abbrev Strips := List (ℝ × ℝ)

def Cover (B : Strips) : Prop :=
  ∀ y ∈ Icc (0:ℝ) 1, ∃ b ∈ B, y ∈ Icc b.1 b.2 ∧ 0 ≤ b.1 ∧ b.2 ≤ 1

namespace Rule
variable (P : Rule)

def Strip (T t η h r b : ℝ) : Prop :=
  ∀ x ∈ Ico (0:ℝ) 1,
    P.Check T t η h x r r ∧ P.Check T t η h x b r ∧
    P.Check T t η h x (-r) r ∧ P.Check T t η h x (-b) r

structure EndCheck (B : Strips) (T t η h : ℝ) : Prop where
  K_lower : 1/3 ≤ P.K T t
  K_sq : 2 * P.lam ≤ (P.K T t)^2
  sharp : Sharp (P.K T t) P.lam η
  h_lower : -P.A*P.t₀^2 ≤ h
  strip : ∀ b ∈ B, P.Strip T t η h b.1 b.2

def loss (a T₀ t₀ T₁ t₁ : ℝ) :=
  max 0 (P.A-a-(T₁-T₀)/(t₁-t₀)/P.α) * (t₁-t₀)^2 / 4

structure Panel (B : Strips) (a T₀ t₀ T₁ t₁ η h₀ h₁ : ℝ) : Prop where
  lt : t₀ < t₁
  eta : η ∈ Icc (0:ℝ) (1/2)
  left : P.EndCheck B T₀ t₀ η h₀
  right : P.EndCheck B T₁ t₁ η h₁
  left_bound : h₀ ≤ P.H T₀ t₀ - P.loss a T₀ t₀ T₁ t₁
  right_bound : h₁ ≤ P.H T₁ t₁ - P.loss a T₀ t₀ T₁ t₁

end Rule
end Spencer.Harmonic
