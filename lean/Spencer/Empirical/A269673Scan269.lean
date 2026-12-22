import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel033

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l269_0 : check priceData P269 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l269_1 : check priceData P269 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l269_2 : check priceData P269 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft269 : checked priceData P269 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l269_0,l269_1,l269_2,Bool.and_self]

private theorem r269_0 : check priceData P269 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r269_1 : check priceData P269 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r269_2 : check priceData P269 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight269 : checked priceData P269 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r269_0,r269_1,r269_2,Bool.and_self]

end Spencer.Empirical.A269673
