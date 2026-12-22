import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel019

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l158_0 : check priceData P158 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l158_1 : check priceData P158 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l158_2 : check priceData P158 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l158_3 : check priceData P158 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l158_4 : check priceData P158 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft158 : checked priceData P158 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l158_0,l158_1,l158_2,l158_3,l158_4,Bool.and_self]

private theorem r158_0 : check priceData P158 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r158_1 : check priceData P158 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r158_2 : check priceData P158 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r158_3 : check priceData P158 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r158_4 : check priceData P158 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight158 : checked priceData P158 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r158_0,r158_1,r158_2,r158_3,r158_4,Bool.and_self]

end Spencer.Empirical.A269673
