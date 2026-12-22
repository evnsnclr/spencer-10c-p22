import Spencer.Empirical.A269673ShiftData
import Spencer.Global.BivarJets

/-! # Smoothness of the polynomial resource shift -/
namespace Spencer.Empirical.A269673
open Spencer.Global.Bivar

theorem shift_smooth (v : ℝ) : HasDerivAt σ (σp v) v := by
  have hs := (movingSmooth_eval σnum [] lo Δ D 1).L_deriv v
  simp only [div_div] at hs
  exact hs

theorem shift_diff : Differentiable ℝ σp := by
  have hs := (movingSmooth_eval σnum [] lo Δ D 1).Lp_diff
  simp only [div_div] at hs
  exact hs

end Spencer.Empirical.A269673
