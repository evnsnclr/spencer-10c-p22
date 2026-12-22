import Spencer.Offset.QLeft
import Spencer.Offset.QBoth
import Spencer.Offset.QOuter
import Spencer.Offset.QRight
import Spencer.Legendre.Truncate
open Set
namespace Spencer.Offset.P19
open Global.Bivar Legendre
noncomputable section
set_option maxHeartbeats 3000000
def cutNum (f : ℝ → U) (t : ℝ) : U := if t ≤ l then f t else []

theorem pieces (t : ℝ) (ht : t ∈ Icc a b) :
    cert slope (cutNum unum t) (cutNum hnum t) (cutNum jnum t) (pc t) ∧
    cert curvature (cutNum unum t) (cutNum hnum t) (cutNum jnum t) (pc t) := by
  by_cases hl : t ≤ l
  · simp only [cutNum,if_pos hl,unum,hnum,jnum,span]
    by_cases hc : t ≤ c
    · simp only [if_pos hc]
      exact ⟨slopeLeft t ⟨ht.1,hc⟩,curvatureLeft t ⟨ht.1,hc⟩⟩
    simp only [if_neg hc]
    by_cases hm : t ≤ m
    · simp only [if_pos hm]
      exact ⟨slopeBoth t ⟨le_of_not_ge hc,hm⟩,curvatureBoth t ⟨le_of_not_ge hc,hm⟩⟩
    simp only [if_neg hm]
    exact ⟨slopeOuter t ⟨le_of_not_ge hm,hl⟩,curvatureOuter t ⟨le_of_not_ge hm,hl⟩⟩
  simp only [cutNum,if_neg hl]
  exact ⟨slopeRight t ⟨le_of_not_ge hl,ht.2⟩,curvatureRight t ⟨le_of_not_ge hl,ht.2⟩⟩

lemma eval_slope (f : U) (t : ℝ) : ueval (slope f) (pc t) =
    -1694 * ueval f (pc t) - 200*t*ueval (ud f) (pc t) := by
  rw [slope,ueval_sub,ueval_scale,ueval_mul]
  have eq : ueval [253,847] (pc t) = 200*t := by
    simp [ueval,pc,a,b]
    ring
  rw [eq]; norm_num

lemma ud_nil_aux : ud [] = [] := rfl
lemma eval_nil_aux (x : ℝ) : ueval [] x = 0 := rfl

theorem W_positive (e : ℝ) (he : e ∈ Icc (-E) E) (t : ℝ) (ht : t ∈ Icc a b) :
    0 < (raw.truncate l).ddY e t := by
  have z := from_cert (pieces t ht).2 e he
  apply (mul_pos_iff_of_pos_left (show 0 < UD*(b-a)^2 by norm_num [UD,b,a])).mp
  unfold curvature cutNum at z
  by_cases hl : t ≤ l <;>
    simp only [Base.ddY,raw,Base.truncate,Closing.cutoff,p'',u'',h'',j'',hl,
      ↓reduceIte,ud_nil_aux,eval_nil_aux] at z ⊢ <;>
    norm_num [UD,PD,a,b,weight] at z ⊢ <;> linarith only [z]

theorem S_positive (e : ℝ) (he : e ∈ Icc (-E) E) (t : ℝ) (ht : t ∈ Icc a b) :
    0 < (raw.truncate l).S e t := by
  have z := from_cert (pieces t ht).1 e he
  simp only [eval_slope,cutNum] at z
  apply (mul_pos_iff_of_pos_left (show 0 < 847*UD by norm_num [UD])).mp
  by_cases hl : t ≤ l <;>
    simp only [Base.S,Base.dY,Base.Y,Base.YF,raw,Base.truncate,Closing.cutoff,p',u',h',j',
      p,u,h,j,hl,↓reduceIte,ud_nil_aux,eval_nil_aux] at z ⊢ <;>
    norm_num [UD,PD,a,b,weight] at z ⊢ <;> linarith only [z]
end
end Spencer.Offset.P19
