import Spencer.Offset.Quadratic
open Set
namespace Spencer.Offset.P19
open Global.Bivar
set_option maxHeartbeats 0
set_option maxRecDepth 12000

theorem slopeRight0_0 : fast 547 847 847 (ctrl slope [] [] [] (-6800) (-289)) = true := by decide +kernel
theorem slopeRight0_1 : fast 547 847 847 (ctrl slope [] [] [] (0) (289)) = true := by decide +kernel
theorem slopeRight0_2 : fast 547 847 847 (ctrl slope [] [] [] (6800) (-289)) = true := by decide +kernel
theorem slopeRight (t : ℝ) (ht : t ∈ Icc l b) : cert slope [] [] [] (pc t) := by
  refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeRight0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeRight0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeRight0_2⟩
  all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢; constructor <;> linarith
theorem curvatureRight0_0 : fast 547 847 847 (ctrl curvature [] [] [] (-6800) (-289)) = true := by decide +kernel
theorem curvatureRight0_1 : fast 547 847 847 (ctrl curvature [] [] [] (0) (289)) = true := by decide +kernel
theorem curvatureRight0_2 : fast 547 847 847 (ctrl curvature [] [] [] (6800) (-289)) = true := by decide +kernel
theorem curvatureRight (t : ℝ) (ht : t ∈ Icc l b) : cert curvature [] [] [] (pc t) := by
  refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureRight0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureRight0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureRight0_2⟩
  all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢; constructor <;> linarith
end Spencer.Offset.P19
