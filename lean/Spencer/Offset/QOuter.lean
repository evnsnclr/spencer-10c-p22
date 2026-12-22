import Spencer.Offset.Quadratic
open Set
namespace Spencer.Offset.P19
open Global.Bivar
set_option maxHeartbeats 0
set_option maxRecDepth 12000

theorem slopeOuter0_0 : fast 223 547 847 (ctrl slope unumOuter hnumOuter jnumOuter (-6800) (-289)) = true := by decide +kernel
theorem slopeOuter0_1 : fast 223 547 847 (ctrl slope unumOuter hnumOuter jnumOuter (0) (289)) = true := by decide +kernel
theorem slopeOuter0_2 : fast 223 547 847 (ctrl slope unumOuter hnumOuter jnumOuter (6800) (-289)) = true := by decide +kernel
theorem slopeOuter (t : ℝ) (ht : t ∈ Icc m l) : cert slope unumOuter hnumOuter jnumOuter (pc t) := by
  refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeOuter0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeOuter0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeOuter0_2⟩
  all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢; constructor <;> linarith
theorem curvatureOuter0_0 : fast 223 547 847 (ctrl curvature unumOuter hnumOuter jnumOuter (-6800) (-289)) = true := by decide +kernel
theorem curvatureOuter0_1 : fast 223 547 847 (ctrl curvature unumOuter hnumOuter jnumOuter (0) (289)) = true := by decide +kernel
theorem curvatureOuter0_2 : fast 223 547 847 (ctrl curvature unumOuter hnumOuter jnumOuter (6800) (-289)) = true := by decide +kernel
theorem curvatureOuter (t : ℝ) (ht : t ∈ Icc m l) : cert curvature unumOuter hnumOuter jnumOuter (pc t) := by
  refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureOuter0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureOuter0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureOuter0_2⟩
  all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢; constructor <;> linarith
end Spencer.Offset.P19
