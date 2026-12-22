import Spencer.Harmonic.Data
import Mathlib.Analysis.MeanInequalities

/-!
# Hölder allocation of the two Fourier weights

Weighted AM-GM, with one additional index of weight equal to the unused
resource, gives the required two-atom Hölder estimate. A coordinate using no
resource may have both factors equal to one.
-/

noncomputable section
open Finset Real
namespace Spencer.Harmonic

variable {ι : Type*} [Fintype ι]

private theorem weighted (w y : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hb : (∑ i, w i) ≤ 1) (hy : ∀ i, 0 ≤ y i) :
    (∏ i, (y i)^(w i)) ≤ 1 - (∑ i, w i) + ∑ i, w i*y i := by
  let W : Option ι → ℝ := fun i => i.elim (1-∑ i, w i) w
  let Y : Option ι → ℝ := fun i => i.elim 1 y
  have hW (i) (_ : i ∈ univ) : 0 ≤ W i := by
    cases i
    · exact sub_nonneg.mpr hb
    · exact hw _
  have hY (i) (_ : i ∈ univ) : 0 ≤ Y i := by
    cases i
    · exact zero_le_one
    · exact hy _
  have hs : (∑ i, W i) = 1 := by rw [Fintype.sum_option]; exact sub_add_cancel _ _
  have h := Real.geom_mean_le_arith_mean_weighted univ W Y hW hs hY
  rw [Fintype.prod_option, Fintype.sum_option] at h
  simpa only [Y, W, Option.elim_none, Option.elim_some, Real.one_rpow, one_mul, mul_one] using h

private theorem product_le (w u : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hb : (∑ i, w i) ≤ 1) (hu : ∀ i, 0 ≤ u i)
    (hz : ∀ i, w i = 0 → u i = 1) :
    (∏ i, u i) ≤ 1 - (∑ i, w i) + ∑ i, w i * (u i)^(1/w i) := by
  refine le_trans ?_ (weighted w (fun i => (u i)^(1/w i)) hw hb
    (fun i => Real.rpow_nonneg (hu i) _))
  apply le_of_eq
  refine prod_congr rfl fun i _ => ?_
  by_cases h : w i = 0
  · simp [hz i h]
  · rw [← Real.rpow_mul (hu i), one_div, inv_mul_cancel₀ h, Real.rpow_one]

/-- Two-atom Hölder with an explicit exponential majorant at each index. -/
theorem holder (w E F G : ι → ℝ) {η : ℝ} (hη : η ∈ Set.Icc (0:ℝ) 1)
    (hw : ∀ i, 0 ≤ w i) (hb : (∑ i, w i) ≤ 1)
    (hf : ∀ i, 0 ≤ F i) (hg : ∀ i, 0 ≤ G i)
    (hz : ∀ i, w i = 0 → F i = 1 ∧ G i = 1 ∧ E i = 0)
    (h : ∀ i, 0 < w i → (1-η)*(F i)^(1/w i) + η*(G i)^(1/w i) ≤ exp (E i/w i)) :
    (1-η)*(∏ i, F i) + η*(∏ i, G i) ≤ exp (∑ i, E i) := by
  let f := fun i => F i / exp (E i)
  let g := fun i => G i / exp (E i)
  have h0 (i) (hi : w i = 0) : f i = 1 ∧ g i = 1 := by
    obtain ⟨a,b,c⟩ := hz i hi
    simp [f,g,a,b,c]
  have h1 := product_le w f hw hb (fun i => div_nonneg (hf i) (exp_pos _).le)
    (fun i hi => (h0 i hi).1)
  have h2 := product_le w g hw hb (fun i => div_nonneg (hg i) (exp_pos _).le)
    (fun i hi => (h0 i hi).2)
  have h3 (i) :
      (1-η)*(w i*(f i)^(1/w i)) + η*(w i*(g i)^(1/w i)) ≤ w i := by
    rcases (hw i).eq_or_lt with hi | hi
    · simp [← hi]
    have hh := (div_le_one (exp_pos _)).mpr (h i hi)
    unfold f g
    rw [Real.div_rpow (hf i) (exp_pos _).le, Real.div_rpow (hg i) (exp_pos _).le,
      ← Real.exp_mul, mul_one_div]
    convert mul_le_mul_of_nonneg_left hh hi.le using 1 <;> first | rfl | ring
  have hs := sum_le_sum (s := univ) (fun i _ => h3 i)
  rw [sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at hs
  have hh : (1-η)*(∏ i, f i) + η*(∏ i, g i) ≤ 1 := by
    linarith only [mul_le_mul_of_nonneg_left h1 (sub_nonneg.mpr hη.2),
      mul_le_mul_of_nonneg_left h2 hη.1, hs]
  rw [← div_le_one (exp_pos _), add_div, mul_div_assoc, mul_div_assoc, Real.exp_sum,
    ← Finset.prod_div_distrib, ← Finset.prod_div_distrib]
  exact hh

end Spencer.Harmonic
