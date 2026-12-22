import Spencer.Offset.Quadratic
open Set
namespace Spencer.Offset.P19
open Global.Bivar
set_option maxHeartbeats 0
set_option maxRecDepth 12000

theorem slopeLeft0_0 : fast 0 77 1694 (ctrl slope unumLeft hnumLeft jnumLeft (-6800) (-289)) = true := by decide +kernel
theorem slopeLeft0_1 : fast 0 77 1694 (ctrl slope unumLeft hnumLeft jnumLeft (0) (289)) = true := by decide +kernel
theorem slopeLeft0_2 : fast 0 77 1694 (ctrl slope unumLeft hnumLeft jnumLeft (6800) (-289)) = true := by decide +kernel
theorem slopeLeft1_0 : fast 77 154 1694 (ctrl slope unumLeft hnumLeft jnumLeft (-6800) (-289)) = true := by decide +kernel
theorem slopeLeft1_1 : fast 77 154 1694 (ctrl slope unumLeft hnumLeft jnumLeft (0) (289)) = true := by decide +kernel
theorem slopeLeft1_2 : fast 77 154 1694 (ctrl slope unumLeft hnumLeft jnumLeft (6800) (-289)) = true := by decide +kernel
theorem slopeLeft (t : ℝ) (ht : t ∈ Icc a c) : cert slope unumLeft hnumLeft jnumLeft (pc t) := by
  by_cases h0 : pc t ≤ 77/1694
  · refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeLeft0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeLeft0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeLeft0_2⟩
    all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢; constructor <;> linarith
  · refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeLeft1_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeLeft1_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeLeft1_2⟩
    all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht h0 ⊢; constructor <;> linarith
theorem curvatureLeft0_0 : fast 0 77 847 (ctrl curvature unumLeft hnumLeft jnumLeft (-6800) (-289)) = true := by decide +kernel
theorem curvatureLeft0_1 : fast 0 77 847 (ctrl curvature unumLeft hnumLeft jnumLeft (0) (289)) = true := by decide +kernel
theorem curvatureLeft0_2 : fast 0 77 847 (ctrl curvature unumLeft hnumLeft jnumLeft (6800) (-289)) = true := by decide +kernel
theorem curvatureLeft (t : ℝ) (ht : t ∈ Icc a c) : cert curvature unumLeft hnumLeft jnumLeft (pc t) := by
  refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureLeft0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureLeft0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureLeft0_2⟩
  all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢; constructor <;> linarith
end Spencer.Offset.P19
