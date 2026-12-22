import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel014

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l112_0 : check priceData P112 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l112_1 : check priceData P112 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l112_2 : check priceData P112 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft112 : checked priceData P112 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l112_0,l112_1,l112_2,Bool.and_self]

private theorem r112_0 : check priceData P112 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r112_1 : check priceData P112 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r112_2 : check priceData P112 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight112 : checked priceData P112 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r112_0,r112_1,r112_2,Bool.and_self]

end Spencer.Empirical.A269673
