import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel007

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l060_0 : check priceData P060 543 23 14 12 .left .left 2 0 = true := by decide +kernel
private theorem l060_1 : check priceData P060 543 23 14 12 .left .left 2 1 = true := by decide +kernel

theorem checkedLeft060 : checked priceData P060 543 23 14 12 .left .left 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    l060_0,l060_1,Bool.and_self]

private theorem r060_0 : check priceData P060 543 23 14 12 .right .plain 2 0 = true := by decide +kernel
private theorem r060_1 : check priceData P060 543 23 14 12 .right .plain 2 1 = true := by decide +kernel

theorem checkedRight060 : checked priceData P060 543 23 14 12 .right .plain 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    r060_0,r060_1,Bool.and_self]

end Spencer.Empirical.A269673
