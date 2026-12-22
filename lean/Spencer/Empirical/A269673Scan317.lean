import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel039

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l317_0 : check priceData P317 703 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l317_1 : check priceData P317 703 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l317_2 : check priceData P317 703 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l317_3 : check priceData P317 703 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft317 : checked priceData P317 703 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l317_0,l317_1,l317_2,l317_3,Bool.and_self]

private theorem r317_0 : check priceData P317 703 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r317_1 : check priceData P317 703 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r317_2 : check priceData P317 703 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r317_3 : check priceData P317 703 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight317 : checked priceData P317 703 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r317_0,r317_1,r317_2,r317_3,Bool.and_self]

end Spencer.Empirical.A269673
