import Spencer.Harmonic.Strip

/-!
# Interpolating the scaled coordinate tests in t

We multiply both branch weights by exp (−ρh). Their resulting upper bound
is independent of the margin, while the adjusted logarithms are affine
when T and h are interpolated.
-/
noncomputable section
open Real Set
namespace Spencer.Harmonic.Rule

variable {P : Rule} (h : Regular P)
variable {x c r η T t H u v T₀ T₁ t₀ t₁ h₀ h₁ : ℝ}

lemma Check.relax (hc : P.Check T t η H x c r) {H' : ℝ} (hh : H ≤ H') :
    P.Check T t η H' x c r :=
  hc.trans (exp_le_exp.mpr (sub_le_sub_right hh _))

include h in
lemma scaled (hx : x ∈ Ico (0:ℝ) 1) (hr : r ∈ Icc (0:ℝ) 1) :
    P.Check T t η H x c r ↔
    mix η (P.ρ x) r
      (exp (-P.ρ x*H) * P.plus T t x c)
      (exp (-P.ρ x*H) * P.minus T t x c) ≤ exp (-(P.cost x / P.ρ x)) := by
  have hρ := (h.resource x hx).1
  rw [Check, mix_scale hr (exp_pos _).le (P.plus_positive _ _ _ _).le
    (minus_positive h _ _ _ hx).le, ← exp_mul,
    show -P.ρ x*H*(1/P.ρ x) = -H by field_simp, exp_neg, ← div_eq_inv_mul,
    div_le_iff₀ (exp_pos _), ← exp_add, add_comm (-(P.cost x / P.ρ x)), sub_eq_add_neg]

lemma K_affine (P : Rule) (T₀ t₀ T₁ t₁ : ℝ) (hs : u+v=1) :
    P.K (u*T₀+v*T₁) (u*t₀+v*t₁) = u*P.K T₀ t₀ + v*P.K T₁ t₁ := by
  unfold K
  linear_combination -P.α*P.μ*hs

private lemma exp_affine {M : ℝ} (hM : 0 ≤ M) (ρ X Y Z D K₀ K₁ : ℝ)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1) :
    exp (-ρ*(u*h₀+v*h₁)) *
      (M*exp (-(u*T₀+v*T₁)*X - (u*K₀+v*K₁)*Y*Z - D)) ≤
    u*(exp (-ρ*h₀) * (M*exp (-T₀*X-K₀*Y*Z-D))) +
    v*(exp (-ρ*h₁) * (M*exp (-T₁*X-K₁*Y*Z-D))) := by
  have hcv := convexOn_exp.2 (Set.mem_univ (-ρ*h₀+(-T₀*X-K₀*Y*Z-D)))
    (Set.mem_univ (-ρ*h₁+(-T₁*X-K₁*Y*Z-D))) hu hv hs
  simp only [smul_eq_mul] at hcv
  have he : -ρ*(u*h₀+v*h₁)+(-(u*T₀+v*T₁)*X-(u*K₀+v*K₁)*Y*Z-D) =
      u*(-ρ*h₀+(-T₀*X-K₀*Y*Z-D))+v*(-ρ*h₁+(-T₁*X-K₁*Y*Z-D)) := by
    linear_combination D*hs
  rw [← he] at hcv
  simp only [exp_add] at hcv
  linarith only [mul_le_mul_of_nonneg_left hcv hM]

include h in
lemma Check.interpolate (hx : x ∈ Ico (0:ℝ) 1) (hr : r ∈ Icc (0:ℝ) 1)
    (hη : η ∈ Icc (0:ℝ) (1/2)) (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : u+v=1)
    (h0 : P.Check T₀ t₀ η h₀ x c r) (h1 : P.Check T₁ t₁ η h₁ x c r) :
    P.Check (u*T₀+v*T₁) (u*t₀+v*t₁) η (u*h₀+v*h₁) x c r := by
  rw [scaled h hx hr] at h0 h1 ⊢
  refine mix_interp (h.resource x hx) hη hr
    (mul_nonneg (exp_pos _).le (P.plus_positive _ _ _ _).le)
    (mul_nonneg (exp_pos _).le (minus_positive h _ _ _ hx).le)
    (mul_nonneg (exp_pos _).le (P.plus_positive _ _ _ _).le)
    (mul_nonneg (exp_pos _).le (minus_positive h _ _ _ hx).le)
    (mul_nonneg (exp_pos _).le (P.plus_positive _ _ _ _).le)
    (mul_nonneg (exp_pos _).le (minus_positive h _ _ _ hx).le)
    hu hv hs ?_ ?_ h0 h1
  · unfold plus
    rw [P.K_affine _ _ _ _ hs]
    simpa only [one_mul] using exp_affine (T₀ := T₀) (T₁ := T₁)
      (h₀ := h₀) (h₁ := h₁) zero_le_one (P.ρ x) (z x) (1-c) (z x)
      (P.lam*(1-c)^2*(z x)^2) (P.K T₀ t₀) (P.K T₁ t₁) hu hv hs
  · unfold minus
    rw [P.K_affine _ _ _ _ hs]
    exact exp_affine
      (mul_nonneg (sub_nonneg.mpr hx.2.le) (h.V_pos x ⟨hx.1,hx.2.le⟩).le)
      (P.ρ x) (1+x) (1+c) (1+x) (P.lam*(1+c)^2*(1+x)^2)
      (P.K T₀ t₀) (P.K T₁ t₁) hu hv hs

end Spencer.Harmonic.Rule
