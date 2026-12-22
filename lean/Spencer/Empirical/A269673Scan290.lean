import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel036

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l290_0 : check priceData P290 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l290_1 : check priceData P290 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l290_2 : check priceData P290 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft290 : checked priceData P290 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l290_0,l290_1,l290_2,Bool.and_self]

private theorem r290_0 : check priceData P290 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r290_1 : check priceData P290 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r290_2 : check priceData P290 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight290 : checked priceData P290 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r290_0,r290_1,r290_2,Bool.and_self]

end Spencer.Empirical.A269673
