import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel015

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l126_0 : check priceData P126 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l126_1 : check priceData P126 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l126_2 : check priceData P126 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft126 : checked priceData P126 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l126_0,l126_1,l126_2,Bool.and_self]

private theorem r126_0 : check priceData P126 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r126_1 : check priceData P126 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r126_2 : check priceData P126 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight126 : checked priceData P126 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r126_0,r126_1,r126_2,Bool.and_self]

end Spencer.Empirical.A269673
