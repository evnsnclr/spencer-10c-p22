import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel020

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l163_0 : check priceData P163 639 23 14 12 .left .left 5 0 = true := by decide +kernel
private theorem l163_1 : check priceData P163 639 23 14 12 .left .left 5 1 = true := by decide +kernel
private theorem l163_2 : check priceData P163 639 23 14 12 .left .left 5 2 = true := by decide +kernel
private theorem l163_3 : check priceData P163 639 23 14 12 .left .left 5 3 = true := by decide +kernel
private theorem l163_4 : check priceData P163 639 23 14 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft163 : checked priceData P163 639 23 14 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l163_0,l163_1,l163_2,l163_3,l163_4,Bool.and_self]

private theorem r163_0 : check priceData P163 639 23 14 12 .right .plain 5 0 = true := by decide +kernel
private theorem r163_1 : check priceData P163 639 23 14 12 .right .plain 5 1 = true := by decide +kernel
private theorem r163_2 : check priceData P163 639 23 14 12 .right .plain 5 2 = true := by decide +kernel
private theorem r163_3 : check priceData P163 639 23 14 12 .right .plain 5 3 = true := by decide +kernel
private theorem r163_4 : check priceData P163 639 23 14 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight163 : checked priceData P163 639 23 14 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r163_0,r163_1,r163_2,r163_3,r163_4,Bool.and_self]

end Spencer.Empirical.A269673
