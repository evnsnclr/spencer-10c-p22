import Spencer.Offset.P19RowsEval
import Spencer.Offset.P19Shape
import Spencer.Offset.Bands19
import Spencer.Offset.Positive
import Spencer.Closing.Cover

/-! # Domains and joint shape control on the four intervals -/
namespace Spencer.Offset.P19
open Spencer.Closing hiding Base Barrier center d
open Set Global.Bivar Check

lemma ez_range {e : ℝ} (he : e ∈ Icc (-E) E) : ez e ∈ Icc (0:ℝ) 1 := by
  norm_num [ez,E,Set.mem_Icc] at *
  constructor <;> linarith

lemma base_pos {e : ℝ} (he : e ∈ Icc (-E) E) : 0 < 1-e^2/2 := by
  norm_num [E,Set.mem_Icc] at he
  nlinarith [mul_nonneg (sub_nonneg.mpr he.2) (sub_nonneg.mpr he.1)]

lemma bounds_unit {e : ℝ} (he : e ∈ Icc (-E) E) : unitRect.has 0 (ez e) := by
  simpa [unitRect,Rect.has] using ez_range he

lemma bounds_right {t e : ℝ} (he : e ∈ Icc (-E) E) (ht : t ∈ Icc l b) :
    rightRect.has (pc t) (ez e) := by
  refine ⟨?_,by simpa [rightRect] using ez_range he⟩
  norm_num [rightRect,pc,a,b,l,Set.mem_Icc] at *
  constructor <;> linarith

lemma row_pos {t e : ℝ} (he : e ∈ Icc (-E) E) (ht : t ∈ Icc a b) :
    0 < (row e t).Y := by
  rcases le_or_gt t l with hu|hu
  · change 0 < (raw.truncate l).Y e t
    simpa only [Legendre.Base.Y,Legendre.Base.YF,Legendre.Base.truncate,cutoff,if_pos hu] using Y_pos e he t ⟨ht.1,hu⟩
  · rw [← right_val t e hu]
    change 0 < (p₀*base).val (pc t) (ez e)
    rw [Form.val_mul,p₀_val,base_val]
    exact mul_pos (p_pos t ht) (base_pos he)

lemma charge_pos {t : ℝ} (ht : t ∈ Icc a b) : 0 < (raw.truncate l).J t := by
  rcases le_or_gt t l with hu|hu
  · simpa only [Legendre.Base.J,Legendre.Base.truncate,cutoff,if_pos hu] using J_pos t ⟨ht.1,hu⟩
  · simpa only [Legendre.Base.J,Legendre.Base.truncate,cutoff,if_neg (not_le.mpr hu),add_zero,raw] using p_pos t ht

structure Verified (r : Region) (rates : Rates Form) : Prop where
  fixed_ok : Covers (Signs.claim fixed.vals rates .fixed r) unitRect
  tail_ok : Covers (Signs.claim tail rates .tail r) unitRect
  right_ok : Covers (Signs.claim right rates .regular r) rightRect
  first_ok : Covers (Signs.claim first.vals rates .regular r) firstRect
  first_rank : Covers (rk first rates r) firstRect
  second_ok : Covers (Signs.claim second.vals rates .regular r) secondRect
  second_rank : Covers (rk second rates r) secondRect
  third_ok : Covers (Signs.claim third.vals rates .regular r) thirdRect
  third_rank : Covers (rk third rates r) thirdRect

variable {r : Region} {rates : Rates Form} {t e : ℝ}
lemma Verified.both (v : Verified r rates) (he : e ∈ Icc (-E) E) (ht : t ∈ Icc a l) :
    holds (Signs.claim (active t).vals rates .regular r) (pc t) (ez e) ∧
    holds (rk (active t) rates r) (pc t) (ez e) := by
  by_cases hc : t ≤ c
  · have h : firstRect.has (pc t) (ez e) := by
      refine ⟨?_,by simpa [firstRect] using ez_range he⟩
      norm_num [firstRect,pc,a,b,c,l,Set.mem_Icc] at *
      constructor <;> linarith
    have eq : active t = first := by simp only [active,first,unum,hnum,jnum,span,if_pos hc]
    rw [eq]
    exact ⟨v.first_ok h,v.first_rank h⟩
  by_cases hm : t ≤ m
  · have h : secondRect.has (pc t) (ez e) := by
      refine ⟨?_,by simpa [secondRect] using ez_range he⟩
      norm_num [secondRect,pc,a,b,c,l,m,Set.mem_Icc] at *
      constructor <;> linarith
    have eq : active t = second := by simp only [active,second,unum,hnum,jnum,span,if_neg hc,if_pos hm]
    rw [eq]
    exact ⟨v.second_ok h,v.second_rank h⟩
  have h : thirdRect.has (pc t) (ez e) := by
    refine ⟨?_,by simpa [thirdRect] using ez_range he⟩
    norm_num [thirdRect,pc,a,b,c,l,m,Set.mem_Icc] at *
    constructor <;> linarith
  have eq : active t = third := by simp only [active,third,unum,hnum,jnum,span,if_neg hc,if_neg hm]
  rw [eq]
  exact ⟨v.third_ok h,v.third_rank h⟩

end Spencer.Offset.P19
