import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel029

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l234_0 : check priceData P234 703 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l234_1 : check priceData P234 703 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l234_2 : check priceData P234 703 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l234_3 : check priceData P234 703 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l234_4 : check priceData P234 703 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft234 : checked priceData P234 703 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l234_0,l234_1,l234_2,l234_3,l234_4,Bool.and_self]

private theorem r234_0 : check priceData P234 703 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r234_1 : check priceData P234 703 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r234_2 : check priceData P234 703 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r234_3 : check priceData P234 703 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r234_4 : check priceData P234 703 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight234 : checked priceData P234 703 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r234_0,r234_1,r234_2,r234_3,r234_4,Bool.and_self]

end Spencer.Empirical.A269673
