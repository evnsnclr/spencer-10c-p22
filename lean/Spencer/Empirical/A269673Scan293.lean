import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel036

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l293_0 : check priceData P293 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l293_1 : check priceData P293 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l293_2 : check priceData P293 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft293 : checked priceData P293 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l293_0,l293_1,l293_2,Bool.and_self]

private theorem r293_0 : check priceData P293 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r293_1 : check priceData P293 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r293_2 : check priceData P293 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight293 : checked priceData P293 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r293_0,r293_1,r293_2,Bool.and_self]

end Spencer.Empirical.A269673
