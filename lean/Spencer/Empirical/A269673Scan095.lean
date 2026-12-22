import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel011

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l095_0 : check priceData P095 831 23 15 12 .left .left 10 0 = true := by decide +kernel
private theorem l095_1 : check priceData P095 831 23 15 12 .left .left 10 1 = true := by decide +kernel
private theorem l095_2 : check priceData P095 831 23 15 12 .left .left 10 2 = true := by decide +kernel
private theorem l095_3 : check priceData P095 831 23 15 12 .left .left 10 3 = true := by decide +kernel
private theorem l095_4 : check priceData P095 831 23 15 12 .left .left 10 4 = true := by decide +kernel
private theorem l095_5 : check priceData P095 831 23 15 12 .left .left 10 5 = true := by decide +kernel
private theorem l095_6 : check priceData P095 831 23 15 12 .left .left 10 6 = true := by decide +kernel
private theorem l095_7 : check priceData P095 831 23 15 12 .left .left 10 7 = true := by decide +kernel
private theorem l095_8 : check priceData P095 831 23 15 12 .left .left 10 8 = true := by decide +kernel
private theorem l095_9 : check priceData P095 831 23 15 12 .left .left 10 9 = true := by decide +kernel

theorem checkedLeft095 : checked priceData P095 831 23 15 12 .left .left 10 = true := by
  simp only [checked,show List.range 10 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] by decide,List.all_cons,List.all_nil,
    l095_0,l095_1,l095_2,l095_3,l095_4,l095_5,l095_6,l095_7,l095_8,l095_9,Bool.and_self]

private theorem r095_0 : check priceData P095 831 23 15 12 .right .plain 10 0 = true := by decide +kernel
private theorem r095_1 : check priceData P095 831 23 15 12 .right .plain 10 1 = true := by decide +kernel
private theorem r095_2 : check priceData P095 831 23 15 12 .right .plain 10 2 = true := by decide +kernel
private theorem r095_3 : check priceData P095 831 23 15 12 .right .plain 10 3 = true := by decide +kernel
private theorem r095_4 : check priceData P095 831 23 15 12 .right .plain 10 4 = true := by decide +kernel
private theorem r095_5 : check priceData P095 831 23 15 12 .right .plain 10 5 = true := by decide +kernel
private theorem r095_6 : check priceData P095 831 23 15 12 .right .plain 10 6 = true := by decide +kernel
private theorem r095_7 : check priceData P095 831 23 15 12 .right .plain 10 7 = true := by decide +kernel
private theorem r095_8 : check priceData P095 831 23 15 12 .right .plain 10 8 = true := by decide +kernel
private theorem r095_9 : check priceData P095 831 23 15 12 .right .plain 10 9 = true := by decide +kernel

theorem checkedRight095 : checked priceData P095 831 23 15 12 .right .plain 10 = true := by
  simp only [checked,show List.range 10 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] by decide,List.all_cons,List.all_nil,
    r095_0,r095_1,r095_2,r095_3,r095_4,r095_5,r095_6,r095_7,r095_8,r095_9,Bool.and_self]

end Spencer.Empirical.A269673
