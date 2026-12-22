import Spencer.Offset.P19Shape
import Spencer.Offset.Compact

/-! # Majorant on all four parts of the compact interval -/

namespace Spencer.Offset.P19
open Set Finset Global.Bivar Harmonic.S1130

lemma tDen_pos : 0 < (tDen:ℝ) := by
  have he : 0 < (expDen:ℝ) := by norm_num [expDen]
  have hf : 0 < (Nat.factorial 20:ℝ) := by exact_mod_cast Nat.factorial_pos 20
  rw [tDen,Int.cast_mul,Int.cast_natCast,Int.cast_pow]
  exact mul_pos hf (pow_pos he _)

lemma eval_expNum (t : ℝ) (hb : t ≤ b) : ueval expNum (pc t) / expDen = Q t := by
  rw [quadratic hb]
  norm_num [ueval,expNum,pc,a,b,expDen]
  ring

private theorem major_of_positive {w : U} {d : ℤ} {t y : ℝ}
    (hd : 0 < (d:ℝ)) (hw : ueval w (pc t) = d*y)
    (hpos : 0 < ueval (majorNum w d) (pc t)) (ht : 1.42 ≤ t) (hb : t ≤ b) :
    Real.exp (-Q t) ≤ y := by
  have hy : 0 ≤ Q t := by
    rw [quadratic hb]
    nlinarith only [sq_nonneg (t-1.42),ht]
  have hsum : ueval (taylor expNum expDen 20) (pc t) =
      tDen * (∑ i ∈ range 21, (Q t)^i / (i.factorial:ℝ)) := by
    rw [eval_taylor _ _ (by norm_num [expDen]),eval_expNum t hb,tDen,Int.cast_mul,
      Int.cast_natCast,Int.cast_pow]
  rw [majorNum,ueval_sub,ueval_mul,hsum,hw,ueval,ueval,Int.cast_mul] at hpos
  have htaylor : 1 < y * ∑ i ∈ range 21, (Q t)^i / (i.factorial:ℝ) := by
    apply lt_of_mul_lt_mul_left _ (mul_nonneg hd.le tDen_pos.le)
    linarith only [hpos]
  have hn : 0 ≤ ∑ i ∈ range 21, (Q t)^i / (i.factorial:ℝ) :=
    sum_nonneg fun _ _ => by positivity
  have hp : 0 ≤ y := by
    by_contra! hn'
    linarith only [htaylor,mul_nonpos_of_nonpos_of_nonneg hn'.le hn]
  rw [Real.exp_neg, ← one_div, div_le_iff₀ (Real.exp_pos _)]
  exact htaylor.le.trans (mul_le_mul_of_nonneg_left (Real.sum_le_exp_of_nonneg hy 21) hp)

theorem major (t : ℝ) (ht : t ∈ Icc 1.42 b) :
    Real.exp (-Q t) ≤ (raw.truncate l).Y 0 t := by
  rcases le_total t l with hl|hl
  · rw [left_eq hl]
    apply major_of_positive uDen_pos (eval_yNum t) _ ht.1 ht.2
    rcases le_or_gt t c with hc|hc
    · rw [unum,span,if_pos hc]
      exact majorLeft_cert t ⟨ht.1,hc⟩
    rcases le_or_gt t m with hm|hm
    · rw [unum,span,if_neg (not_le.mpr hc),if_pos hm]
      exact majorBoth_cert t ⟨hc.le,hm⟩
    · rw [unum,span,if_neg (not_le.mpr hc),if_neg (not_le.mpr hm)]
      exact majorOuter_cert t ⟨hm.le,hl⟩
  · rw [right_eq hl]
    have hp : ueval pnum (pc t) = pDen * p t := by
      rw [p,show (pDen:ℝ) = PD by norm_num [PD,pDen]]
      exact (mul_div_cancel₀ _ (by norm_num [PD])).symm
    exact major_of_positive (by norm_num [pDen]) hp (majorRight_cert t ⟨hl,ht.2⟩) ht.1 ht.2

end Spencer.Offset.P19
