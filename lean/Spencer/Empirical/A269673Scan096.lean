import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel012

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l096_0 : check priceData P096 831 23 15 12 .left .left 10 0 = true := by decide +kernel
private theorem l096_1 : check priceData P096 831 23 15 12 .left .left 10 1 = true := by decide +kernel
private theorem l096_2 : check priceData P096 831 23 15 12 .left .left 10 2 = true := by decide +kernel
private theorem l096_3 : check priceData P096 831 23 15 12 .left .left 10 3 = true := by decide +kernel
private theorem l096_4 : check priceData P096 831 23 15 12 .left .left 10 4 = true := by decide +kernel
private theorem l096_5 : check priceData P096 831 23 15 12 .left .left 10 5 = true := by decide +kernel
private theorem l096_6 : check priceData P096 831 23 15 12 .left .left 10 6 = true := by decide +kernel
private theorem l096_7 : check priceData P096 831 23 15 12 .left .left 10 7 = true := by decide +kernel
private theorem l096_8 : check priceData P096 831 23 15 12 .left .left 10 8 = true := by decide +kernel
private theorem l096_9 : check priceData P096 831 23 15 12 .left .left 10 9 = true := by decide +kernel

theorem checkedLeft096 : checked priceData P096 831 23 15 12 .left .left 10 = true := by
  simp only [checked,show List.range 10 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] by decide,List.all_cons,List.all_nil,
    l096_0,l096_1,l096_2,l096_3,l096_4,l096_5,l096_6,l096_7,l096_8,l096_9,Bool.and_self]

private theorem r096_0 : check priceData P096 831 23 15 12 .right .plain 10 0 = true := by decide +kernel
private theorem r096_1 : check priceData P096 831 23 15 12 .right .plain 10 1 = true := by decide +kernel
private theorem r096_2 : check priceData P096 831 23 15 12 .right .plain 10 2 = true := by decide +kernel
private theorem r096_3 : check priceData P096 831 23 15 12 .right .plain 10 3 = true := by decide +kernel
private theorem r096_4 : check priceData P096 831 23 15 12 .right .plain 10 4 = true := by decide +kernel
private theorem r096_5 : check priceData P096 831 23 15 12 .right .plain 10 5 = true := by decide +kernel
private theorem r096_6 : check priceData P096 831 23 15 12 .right .plain 10 6 = true := by decide +kernel
private theorem r096_7 : check priceData P096 831 23 15 12 .right .plain 10 7 = true := by decide +kernel
private theorem r096_8 : check priceData P096 831 23 15 12 .right .plain 10 8 = true := by decide +kernel
private theorem r096_9 : check priceData P096 831 23 15 12 .right .plain 10 9 = true := by decide +kernel

theorem checkedRight096 : checked priceData P096 831 23 15 12 .right .plain 10 = true := by
  simp only [checked,show List.range 10 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] by decide,List.all_cons,List.all_nil,
    r096_0,r096_1,r096_2,r096_3,r096_4,r096_5,r096_6,r096_7,r096_8,r096_9,Bool.and_self]

end Spencer.Empirical.A269673
