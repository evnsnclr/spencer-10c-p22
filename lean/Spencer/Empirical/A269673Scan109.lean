import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel013

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l109_0 : check priceData P109 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l109_1 : check priceData P109 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l109_2 : check priceData P109 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft109 : checked priceData P109 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l109_0,l109_1,l109_2,Bool.and_self]

private theorem r109_0 : check priceData P109 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r109_1 : check priceData P109 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r109_2 : check priceData P109 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight109 : checked priceData P109 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r109_0,r109_1,r109_2,Bool.and_self]

end Spencer.Empirical.A269673
