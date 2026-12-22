import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel010

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l083_0 : check priceData P083 671 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l083_1 : check priceData P083 671 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l083_2 : check priceData P083 671 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l083_3 : check priceData P083 671 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l083_4 : check priceData P083 671 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l083_5 : check priceData P083 671 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l083_6 : check priceData P083 671 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft083 : checked priceData P083 671 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l083_0,l083_1,l083_2,l083_3,l083_4,l083_5,l083_6,Bool.and_self]

private theorem r083_0 : check priceData P083 671 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r083_1 : check priceData P083 671 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r083_2 : check priceData P083 671 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r083_3 : check priceData P083 671 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r083_4 : check priceData P083 671 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r083_5 : check priceData P083 671 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r083_6 : check priceData P083 671 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight083 : checked priceData P083 671 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r083_0,r083_1,r083_2,r083_3,r083_4,r083_5,r083_6,Bool.and_self]

end Spencer.Empirical.A269673
