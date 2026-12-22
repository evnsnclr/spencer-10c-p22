import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel019

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l154_0 : check priceData P154 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l154_1 : check priceData P154 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l154_2 : check priceData P154 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft154 : checked priceData P154 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l154_0,l154_1,l154_2,Bool.and_self]

private theorem r154_0 : check priceData P154 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r154_1 : check priceData P154 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r154_2 : check priceData P154 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight154 : checked priceData P154 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r154_0,r154_1,r154_2,Bool.and_self]

end Spencer.Empirical.A269673
