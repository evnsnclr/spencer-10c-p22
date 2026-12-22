import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel021

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l172_0 : check priceData P172 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l172_1 : check priceData P172 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l172_2 : check priceData P172 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft172 : checked priceData P172 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l172_0,l172_1,l172_2,Bool.and_self]

private theorem r172_0 : check priceData P172 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r172_1 : check priceData P172 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r172_2 : check priceData P172 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight172 : checked priceData P172 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r172_0,r172_1,r172_2,Bool.and_self]

end Spencer.Empirical.A269673
