import Spencer.Offset.Quadratic
open Set
namespace Spencer.Offset.P19
open Global.Bivar
set_option maxHeartbeats 0
set_option maxRecDepth 12000

theorem slopeBoth0_0 : fast 77 223 847 (ctrl slope unumBoth hnumBoth jnumBoth (-6800) (-289)) = true := by decide +kernel
theorem slopeBoth0_1 : fast 77 223 847 (ctrl slope unumBoth hnumBoth jnumBoth (0) (289)) = true := by decide +kernel
theorem slopeBoth0_2 : fast 77 223 847 (ctrl slope unumBoth hnumBoth jnumBoth (6800) (-289)) = true := by decide +kernel
theorem slopeBoth (t : ℝ) (ht : t ∈ Icc c m) : cert slope unumBoth hnumBoth jnumBoth (pc t) := by
  refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeBoth0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeBoth0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ slopeBoth0_2⟩
  all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢; constructor <;> linarith
theorem curvatureBoth0_0 : fast 77 223 847 (ctrl curvature unumBoth hnumBoth jnumBoth (-6800) (-289)) = true := by decide +kernel
theorem curvatureBoth0_1 : fast 77 223 847 (ctrl curvature unumBoth hnumBoth jnumBoth (0) (289)) = true := by decide +kernel
theorem curvatureBoth0_2 : fast 77 223 847 (ctrl curvature unumBoth hnumBoth jnumBoth (6800) (-289)) = true := by decide +kernel
theorem curvatureBoth (t : ℝ) (ht : t ∈ Icc c m) : cert curvature unumBoth hnumBoth jnumBoth (pc t) := by
  refine ⟨fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureBoth0_0, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureBoth0_1, fast_pos _ _ _ _ _ (by decide) (by decide) ?_ curvatureBoth0_2⟩
  all_goals norm_num [mem_Icc,pc,a,b,c,m,l] at ht ⊢; constructor <;> linarith
end Spencer.Offset.P19
