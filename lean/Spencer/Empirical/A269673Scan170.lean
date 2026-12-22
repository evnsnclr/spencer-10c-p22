import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel021

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l170_0 : check priceData P170 639 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l170_1 : check priceData P170 639 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l170_2 : check priceData P170 639 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l170_3 : check priceData P170 639 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l170_4 : check priceData P170 639 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l170_5 : check priceData P170 639 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l170_6 : check priceData P170 639 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft170 : checked priceData P170 639 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l170_0,l170_1,l170_2,l170_3,l170_4,l170_5,l170_6,Bool.and_self]

private theorem r170_0 : check priceData P170 639 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r170_1 : check priceData P170 639 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r170_2 : check priceData P170 639 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r170_3 : check priceData P170 639 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r170_4 : check priceData P170 639 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r170_5 : check priceData P170 639 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r170_6 : check priceData P170 639 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight170 : checked priceData P170 639 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r170_0,r170_1,r170_2,r170_3,r170_4,r170_5,r170_6,Bool.and_self]

end Spencer.Empirical.A269673
