import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel038

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l305_0 : check priceData P305 639 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l305_1 : check priceData P305 639 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l305_2 : check priceData P305 639 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l305_3 : check priceData P305 639 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft305 : checked priceData P305 639 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l305_0,l305_1,l305_2,l305_3,Bool.and_self]

private theorem r305_0 : check priceData P305 639 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r305_1 : check priceData P305 639 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r305_2 : check priceData P305 639 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r305_3 : check priceData P305 639 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight305 : checked priceData P305 639 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r305_0,r305_1,r305_2,r305_3,Bool.and_self]

end Spencer.Empirical.A269673
