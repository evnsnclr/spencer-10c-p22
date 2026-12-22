import Spencer.Harmonic.S1130

/-!
# Regularity of the S1130 coordinate functions
All the shape bounds hold independently of the positive curvature γ.
-/
noncomputable section
open Set
namespace Spencer.Harmonic.S1130

lemma V_lower (γ : ℝ) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    1 ≤ (rule γ).V x := by
  change 1 ≤ 1 + x*(0.607+x*(0.643+x*0.001))
  have := hx.1
  exact le_add_of_nonneg_right (by positivity)

lemma ell_range (γ : ℝ) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    (rule γ).ell x ∈ Ioc (0:ℝ) 0.5 := by
  have h0 := hx.1
  have h1 := hx.2
  have h2 : x^2 ≤ x := by nlinarith
  have h3 : x^3 ≤ x := by nlinarith [mul_le_mul_of_nonneg_left h2 h0]
  change 0 < 0.5+x*(-0.356+x*(-0.079+x*0.105)) ∧
    0.5+x*(-0.356+x*(-0.079+x*0.105)) ≤ 0.5
  constructor
  · linarith only [h1,h2,pow_nonneg h0 3]
  · linarith only [h0,h3,sq_nonneg x]

lemma ell_le_V (γ : ℝ) {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    (rule γ).ell x ≤ (rule γ).V x :=
  (ell_range γ hx).2.trans ((by norm_num : (0.5:ℝ) ≤ 1).trans (V_lower γ hx))

lemma resource_range (γ : ℝ) {x : ℝ} (hx : x ∈ Ico (0:ℝ) 1) :
    (rule γ).ρ x ∈ Ioc (0:ℝ) 1 := by
  have h0 := hx.1
  have h1 := hx.2
  change (1-x)*((1+x)*(0.295-0.0197*x*x)/(1.13+0.75)) ∈ Ioc (0:ℝ) 1
  have hc : 0 < 0.295-0.0197*x*x := by nlinarith
  have hd : 0.295-0.0197*x*x ≤ 0.295 := by nlinarith
  have ha : 1+x ≤ 2 := by linarith
  have hb : 0 < 1-x := sub_pos.mpr h1
  refine ⟨by positivity,?_⟩
  refine (mul_le_of_le_one_left (by positivity) (by linarith only [h0])).trans ?_
  rw [div_le_iff₀ (by norm_num : (0:ℝ) < 1.13+0.75)]
  linarith only [mul_le_mul ha hd hc.le (by norm_num : (0:ℝ) ≤ 2)]

theorem regular (γ : ℝ) (hγ : 0 < γ) : Regular (rule γ) where
  A_pos := by norm_num [rule]
  α_pos := Real.sqrt_pos.mpr (div_pos hγ (by norm_num))
  s_pos := by norm_num [rule]
  t₀_pos := by norm_num [rule]
  V_pos := fun _ hx => zero_lt_one.trans_le (V_lower γ hx)
  ell_pos := fun _ hx => (ell_range γ hx).1
  q_pos := by
    intro x hx
    have he := ell_range γ hx
    apply sub_pos.mpr
    refine (mul_le_of_le_one_left he.1.le (show z x ≤ 1 from sub_le_self _ hx.1)).trans_lt ?_
    linarith only [he.2]
  resource := fun _ hx => resource_range γ hx
  ρ_one := by simp [rule]

end Spencer.Harmonic.S1130
