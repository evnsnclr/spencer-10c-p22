import Spencer.Offset.P19Intervals
import Spencer.Offset.Truncate

/-! # The variable charge and the upper envelope at entry -/

noncomputable section
namespace Spencer.Offset.P19
open Global.Bivar Set
open Legendre (Base)
open Spencer.Closing (cutoff)

lemma p_pos (t : ℝ) (ht : t ∈ Icc a b) : 0 < p t :=
  div_pos (positive_cert t ht) (by norm_num [PD])

lemma dp_neg (t : ℝ) (ht : t ∈ Icc a b) : p' t < 0 := by
  have h := negative_cert t ht
  rw [ueval_scale] at h
  norm_num at h
  exact div_neg_of_neg_of_pos h (by norm_num [PD,b,a])

lemma uDen_pos : 0 < (uDen:ℝ) := by norm_num [uDen]

lemma eval_scaled (t : ℝ) : ueval (uscale weight pnum) (pc t) = uDen * p t := by
  have hd : (uDen:ℝ) = (weight:ℝ)*PD := by norm_num [uDen,weight,PD]
  have hp : 0 < PD := by norm_num [PD]
  rw [ueval_scale,p,hd]
  field_simp

lemma eval_hnum (t : ℝ) : ueval (hnum t) (pc t) = uDen * h t := by
  have hd : (uDen:ℝ) = UD := by norm_num [uDen,UD]
  rw [h,← hd,mul_div_cancel₀ _ uDen_pos.ne']

lemma eval_unum (t : ℝ) : ueval (unum t) (pc t) = uDen * u t := by
  have hd : (uDen:ℝ) = UD := by norm_num [uDen,UD]
  rw [u,← hd,mul_div_cancel₀ _ uDen_pos.ne']

lemma eval_Jnum (t : ℝ) : ueval (charge (jnum t)) (pc t) = uDen * raw.J t := by
  have hd : (uDen:ℝ) = UD := by norm_num [uDen,UD]
  rw [charge,ueval_add,eval_scaled,Base.J,mul_add]
  simp only [raw,j,← hd,mul_div_cancel₀ _ uDen_pos.ne']

lemma eval_yNum (t : ℝ) : ueval (minor (unum t)) (pc t) = uDen * (p t - u t) := by
  rw [minor,ueval_sub,eval_scaled,eval_unum,mul_sub]

lemma gap_outer (t : ℝ) (ht : t ∈ Icc m l) :
    0 ≤ ueval (gap unumOuter hnumOuter jnumOuter) (pc t) := by
  have hb : 0 ≤ ueval boundary (pc t) := by
    norm_num [boundary,ueval,pc,a,b,l,mem_Icc] at ht ⊢
    linarith
  rw [factorization,ueval_mul,ueval_mul,ueval_mul]
  exact mul_nonneg hb (mul_nonneg hb (mul_nonneg hb (dualOuter_cert t ht).le))

lemma charge_cert (t : ℝ) (ht : t ∈ Icc a l) :
    0 < ueval (charge (jnum t)) (pc t) := by
  rcases le_or_gt t c with hc|hc
  · simp only [jnum,hnum,unum,span,if_pos hc]
    exact (chargeLeft_cert t ⟨ht.1,hc⟩)
  rcases le_or_gt t m with hm|hm
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_pos hm]
    exact (chargeBoth_cert t ⟨hc.le,hm⟩)
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_neg (not_le.mpr hm)]
    exact chargeOuter_cert t ⟨hm.le,ht.2⟩

lemma lower_cert (t : ℝ) (ht : t ∈ Icc a l) :
    0 < ueval (lower (hnum t) (jnum t)) (pc t) := by
  rcases le_or_gt t c with hc|hc
  · simp only [jnum,hnum,unum,span,if_pos hc]
    exact (lowerLeft_cert t ⟨ht.1,hc⟩)
  rcases le_or_gt t m with hm|hm
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_pos hm]
    exact (lowerBoth_cert t ⟨hc.le,hm⟩)
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_neg (not_le.mpr hm)]
    exact lowerOuter_cert t ⟨hm.le,ht.2⟩

lemma upper_cert (t : ℝ) (ht : t ∈ Icc a l) :
    0 < ueval (upper (hnum t) (jnum t)) (pc t) := by
  rcases le_or_gt t c with hc|hc
  · simp only [jnum,hnum,unum,span,if_pos hc]
    exact (upperLeft_cert t ⟨ht.1,hc⟩)
  rcases le_or_gt t m with hm|hm
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_pos hm]
    exact (upperBoth_cert t ⟨hc.le,hm⟩)
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_neg (not_le.mpr hm)]
    exact upperOuter_cert t ⟨hm.le,ht.2⟩

lemma margin_cert (t : ℝ) (ht : t ∈ Icc a l) :
    0 < ueval (margin (unum t) (jnum t)) (pc t) := by
  rcases le_or_gt t c with hc|hc
  · simp only [jnum,hnum,unum,span,if_pos hc]
    exact (marginLeft_cert t ⟨ht.1,hc⟩)
  rcases le_or_gt t m with hm|hm
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_pos hm]
    exact (marginBoth_cert t ⟨hc.le,hm⟩)
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_neg (not_le.mpr hm)]
    exact marginOuter_cert t ⟨hm.le,ht.2⟩

lemma dual_cert (t : ℝ) (ht : t ∈ Icc a l) :
    0 ≤ ueval (gap (unum t) (hnum t) (jnum t)) (pc t) := by
  rcases le_or_gt t c with hc|hc
  · simp only [jnum,hnum,unum,span,if_pos hc]
    exact (dualLeft_cert t ⟨ht.1,hc⟩).le
  rcases le_or_gt t m with hm|hm
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_pos hm]
    exact (dualBoth_cert t ⟨hc.le,hm⟩).le
  · simp only [jnum,hnum,unum,span,if_neg (not_le.mpr hc),if_neg (not_le.mpr hm)]
    exact gap_outer t ⟨hm.le,ht.2⟩

lemma J_pos (t : ℝ) (ht : t ∈ Icc a l) : 0 < raw.J t := by
  have hx := charge_cert t ht
  rw [eval_Jnum] at hx
  exact pos_of_mul_pos_right hx uDen_pos.le

lemma h_bound (t : ℝ) (ht : t ∈ Icc a l) : |h t| ≤ raw.J t * E := by
  have h₁ := lower_cert t ht
  have h₂ := upper_cert t ht
  rw [lower,ueval_add,ueval_scale,ueval_scale,eval_Jnum,eval_hnum] at h₁
  rw [upper,ueval_sub,ueval_scale,ueval_scale,eval_Jnum,eval_hnum] at h₂
  norm_num only [Int.cast_ofNat] at h₁ h₂
  unfold E
  rw [abs_le]
  constructor <;> apply le_of_mul_le_mul_left _ uDen_pos <;> linarith only [h₁,h₂]

lemma dual (t : ℝ) (ht : t ∈ Icc a l) : h t ^ 2 ≤ 2 * u t * raw.J t := by
  have hx := dual_cert t ht
  rw [gap,ueval_sub,ueval_scale,
    ueval_mul,ueval_mul,eval_unum,eval_Jnum,eval_hnum,Int.cast_ofNat] at hx
  apply le_of_mul_le_mul_left _ (pow_pos uDen_pos 2)
  linarith only [hx]

lemma Y_pos (e : ℝ) (he : e ∈ Icc (-E) E) (t : ℝ) (ht : t ∈ Icc a l) :
    0 < raw.Y e t := by
  have hx := margin_cert t ht
  rw [margin,ueval_sub,ueval_scale,ueval_scale,eval_yNum,eval_Jnum] at hx
  norm_num only [Int.cast_ofNat] at hx
  have hy : 2*E^2 * raw.J t < p t - u t := by
    apply lt_of_mul_lt_mul_left _ uDen_pos.le
    unfold E
    linarith only [hx]
  have hn := (J_pos t ht).le
  have he' := (abs_le.mpr he)
  have h₁ : -(E^2*raw.J t) ≤ e*h t := by
    have hb := mul_le_mul he' (h_bound t ht) (abs_nonneg _) (by norm_num [E])
    rw [← abs_mul] at hb
    linarith only [(abs_le.mp hb).1]
  have h₂ : e^2 * raw.J t ≤ E^2 * raw.J t :=
    mul_le_mul_of_nonneg_right (by nlinarith only [mul_nonneg (sub_nonneg.mpr he.1) (sub_nonneg.mpr he.2)]) hn
  change 0 < p t - u t + e*h t - e^2 * raw.J t / 2
  linarith only [hy,h₁,h₂,mul_nonneg (sq_nonneg E) hn]

lemma left_eq {t : ℝ} (ht : t ≤ l) : (raw.truncate l).Y 0 t = p t - u t := by
  simp [Base.Y,Base.YF,Base.truncate,cutoff,ht,raw]

lemma right_eq {t : ℝ} (ht : l ≤ t) : (raw.truncate l).Y 0 t = p t := by
  rcases ht.eq_or_lt with rfl|hl
  · rw [left_eq le_rfl,u_zero,sub_zero]
  · simp [Base.Y,Base.YF,Base.truncate,cutoff,not_le.mpr hl,raw]

theorem stop (t : ℝ) (ht : t ∈ Icc a 1.42) : 0.75 ≤ (raw.truncate l).Y 0 t := by
  have h := stop_cert t ht
  have he : unum t = unumLeft := if_pos (ht.2.trans (by norm_num [c]))
  rw [stopNum,← he,ueval_sub,ueval_scale,eval_yNum,ueval,ueval,Int.cast_mul] at h
  rw [left_eq (ht.2.trans (by norm_num [l]))]
  apply le_of_mul_le_mul_left _ uDen_pos
  norm_num only [Int.cast_ofNat] at h
  linarith only [h]

end Spencer.Offset.P19
