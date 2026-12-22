import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel006

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l053_0 : check priceData P053 671 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l053_1 : check priceData P053 671 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l053_2 : check priceData P053 671 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l053_3 : check priceData P053 671 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l053_4 : check priceData P053 671 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l053_5 : check priceData P053 671 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l053_6 : check priceData P053 671 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft053 : checked priceData P053 671 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l053_0,l053_1,l053_2,l053_3,l053_4,l053_5,l053_6,Bool.and_self]

private theorem r053_0 : check priceData P053 671 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r053_1 : check priceData P053 671 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r053_2 : check priceData P053 671 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r053_3 : check priceData P053 671 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r053_4 : check priceData P053 671 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r053_5 : check priceData P053 671 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r053_6 : check priceData P053 671 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight053 : checked priceData P053 671 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r053_0,r053_1,r053_2,r053_3,r053_4,r053_5,r053_6,Bool.and_self]

end Spencer.Empirical.A269673
