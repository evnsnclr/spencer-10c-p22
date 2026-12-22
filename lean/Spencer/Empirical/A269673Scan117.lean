import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel014

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l117_0 : check priceData P117 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l117_1 : check priceData P117 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l117_2 : check priceData P117 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l117_3 : check priceData P117 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l117_4 : check priceData P117 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft117 : checked priceData P117 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l117_0,l117_1,l117_2,l117_3,l117_4,Bool.and_self]

private theorem r117_0 : check priceData P117 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r117_1 : check priceData P117 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r117_2 : check priceData P117 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r117_3 : check priceData P117 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r117_4 : check priceData P117 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight117 : checked priceData P117 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r117_0,r117_1,r117_2,r117_3,r117_4,Bool.and_self]

end Spencer.Empirical.A269673
