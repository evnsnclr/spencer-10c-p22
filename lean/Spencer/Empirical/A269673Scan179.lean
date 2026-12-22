import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel022

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l179_0 : check priceData P179 639 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l179_1 : check priceData P179 639 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l179_2 : check priceData P179 639 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l179_3 : check priceData P179 639 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l179_4 : check priceData P179 639 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l179_5 : check priceData P179 639 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l179_6 : check priceData P179 639 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft179 : checked priceData P179 639 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l179_0,l179_1,l179_2,l179_3,l179_4,l179_5,l179_6,Bool.and_self]

private theorem r179_0 : check priceData P179 639 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r179_1 : check priceData P179 639 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r179_2 : check priceData P179 639 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r179_3 : check priceData P179 639 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r179_4 : check priceData P179 639 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r179_5 : check priceData P179 639 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r179_6 : check priceData P179 639 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight179 : checked priceData P179 639 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r179_0,r179_1,r179_2,r179_3,r179_4,r179_5,r179_6,Bool.and_self]

end Spencer.Empirical.A269673
