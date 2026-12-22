import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel012

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l098_0 : check priceData P098 831 23 15 12 .left .left 10 0 = true := by decide +kernel
private theorem l098_1 : check priceData P098 831 23 15 12 .left .left 10 1 = true := by decide +kernel
private theorem l098_2 : check priceData P098 831 23 15 12 .left .left 10 2 = true := by decide +kernel
private theorem l098_3 : check priceData P098 831 23 15 12 .left .left 10 3 = true := by decide +kernel
private theorem l098_4 : check priceData P098 831 23 15 12 .left .left 10 4 = true := by decide +kernel
private theorem l098_5 : check priceData P098 831 23 15 12 .left .left 10 5 = true := by decide +kernel
private theorem l098_6 : check priceData P098 831 23 15 12 .left .left 10 6 = true := by decide +kernel
private theorem l098_7 : check priceData P098 831 23 15 12 .left .left 10 7 = true := by decide +kernel
private theorem l098_8 : check priceData P098 831 23 15 12 .left .left 10 8 = true := by decide +kernel
private theorem l098_9 : check priceData P098 831 23 15 12 .left .left 10 9 = true := by decide +kernel

theorem checkedLeft098 : checked priceData P098 831 23 15 12 .left .left 10 = true := by
  simp only [checked,show List.range 10 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] by decide,List.all_cons,List.all_nil,
    l098_0,l098_1,l098_2,l098_3,l098_4,l098_5,l098_6,l098_7,l098_8,l098_9,Bool.and_self]

private theorem r098_0 : check priceData P098 831 23 15 12 .right .plain 10 0 = true := by decide +kernel
private theorem r098_1 : check priceData P098 831 23 15 12 .right .plain 10 1 = true := by decide +kernel
private theorem r098_2 : check priceData P098 831 23 15 12 .right .plain 10 2 = true := by decide +kernel
private theorem r098_3 : check priceData P098 831 23 15 12 .right .plain 10 3 = true := by decide +kernel
private theorem r098_4 : check priceData P098 831 23 15 12 .right .plain 10 4 = true := by decide +kernel
private theorem r098_5 : check priceData P098 831 23 15 12 .right .plain 10 5 = true := by decide +kernel
private theorem r098_6 : check priceData P098 831 23 15 12 .right .plain 10 6 = true := by decide +kernel
private theorem r098_7 : check priceData P098 831 23 15 12 .right .plain 10 7 = true := by decide +kernel
private theorem r098_8 : check priceData P098 831 23 15 12 .right .plain 10 8 = true := by decide +kernel
private theorem r098_9 : check priceData P098 831 23 15 12 .right .plain 10 9 = true := by decide +kernel

theorem checkedRight098 : checked priceData P098 831 23 15 12 .right .plain 10 = true := by
  simp only [checked,show List.range 10 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] by decide,List.all_cons,List.all_nil,
    r098_0,r098_1,r098_2,r098_3,r098_4,r098_5,r098_6,r098_7,r098_8,r098_9,Bool.and_self]

end Spencer.Empirical.A269673
