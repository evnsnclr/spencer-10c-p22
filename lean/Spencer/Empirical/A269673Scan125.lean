import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel015

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l125_0 : check priceData P125 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l125_1 : check priceData P125 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l125_2 : check priceData P125 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft125 : checked priceData P125 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l125_0,l125_1,l125_2,Bool.and_self]

private theorem r125_0 : check priceData P125 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r125_1 : check priceData P125 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r125_2 : check priceData P125 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight125 : checked priceData P125 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r125_0,r125_1,r125_2,Bool.and_self]

end Spencer.Empirical.A269673
