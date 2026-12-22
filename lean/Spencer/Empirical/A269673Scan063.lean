import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel007

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l063_0 : check priceData P063 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l063_1 : check priceData P063 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l063_2 : check priceData P063 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft063 : checked priceData P063 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l063_0,l063_1,l063_2,Bool.and_self]

private theorem r063_0 : check priceData P063 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r063_1 : check priceData P063 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r063_2 : check priceData P063 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight063 : checked priceData P063 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r063_0,r063_1,r063_2,Bool.and_self]

end Spencer.Empirical.A269673
