import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel034

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l277_0 : check priceData P277 735 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l277_1 : check priceData P277 735 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l277_2 : check priceData P277 735 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft277 : checked priceData P277 735 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l277_0,l277_1,l277_2,Bool.and_self]

private theorem r277_0 : check priceData P277 735 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r277_1 : check priceData P277 735 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r277_2 : check priceData P277 735 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight277 : checked priceData P277 735 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r277_0,r277_1,r277_2,Bool.and_self]

end Spencer.Empirical.A269673
