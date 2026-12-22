import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel019

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l157_0 : check priceData P157 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l157_1 : check priceData P157 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l157_2 : check priceData P157 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l157_3 : check priceData P157 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l157_4 : check priceData P157 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft157 : checked priceData P157 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l157_0,l157_1,l157_2,l157_3,l157_4,Bool.and_self]

private theorem r157_0 : check priceData P157 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r157_1 : check priceData P157 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r157_2 : check priceData P157 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r157_3 : check priceData P157 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r157_4 : check priceData P157 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight157 : checked priceData P157 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r157_0,r157_1,r157_2,r157_3,r157_4,Bool.and_self]

end Spencer.Empirical.A269673
