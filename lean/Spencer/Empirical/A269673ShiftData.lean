import Spencer.Empirical.A269673Data

/-! # Inverse resource shift in the normalized progress variable -/

namespace Spencer.Empirical.A269673
open Spencer.Global.Bivar

def σnum : B := [[0], [7192800000000], [831308400000000], [-5430272400000000], [22449747600000000], [-56805638400000000], [86115313200000000], [-76321670400000000], [36474585300000000], [-7261336500000000]]

noncomputable def σ (v : ℝ) : ℝ := eval σnum (coord v) 0 / D
noncomputable def σp (v : ℝ) : ℝ := eval (dx σnum) (coord v) 0 / (D * Δ)

end Spencer.Empirical.A269673
