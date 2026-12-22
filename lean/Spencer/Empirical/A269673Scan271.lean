import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel033

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l271_0 : check priceData P271 735 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l271_1 : check priceData P271 735 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l271_2 : check priceData P271 735 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft271 : checked priceData P271 735 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l271_0,l271_1,l271_2,Bool.and_self]

private theorem r271_0 : check priceData P271 735 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r271_1 : check priceData P271 735 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r271_2 : check priceData P271 735 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight271 : checked priceData P271 735 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r271_0,r271_1,r271_2,Bool.and_self]

end Spencer.Empirical.A269673
