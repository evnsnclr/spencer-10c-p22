import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel019

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l159_0 : check priceData P159 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l159_1 : check priceData P159 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l159_2 : check priceData P159 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l159_3 : check priceData P159 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l159_4 : check priceData P159 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft159 : checked priceData P159 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l159_0,l159_1,l159_2,l159_3,l159_4,Bool.and_self]

private theorem r159_0 : check priceData P159 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r159_1 : check priceData P159 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r159_2 : check priceData P159 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r159_3 : check priceData P159 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r159_4 : check priceData P159 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight159 : checked priceData P159 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r159_0,r159_1,r159_2,r159_3,r159_4,Bool.and_self]

end Spencer.Empirical.A269673
