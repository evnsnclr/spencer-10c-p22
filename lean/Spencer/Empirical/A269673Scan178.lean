import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel022

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l178_0 : check priceData P178 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l178_1 : check priceData P178 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l178_2 : check priceData P178 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l178_3 : check priceData P178 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l178_4 : check priceData P178 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft178 : checked priceData P178 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l178_0,l178_1,l178_2,l178_3,l178_4,Bool.and_self]

private theorem r178_0 : check priceData P178 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r178_1 : check priceData P178 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r178_2 : check priceData P178 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r178_3 : check priceData P178 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r178_4 : check priceData P178 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight178 : checked priceData P178 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r178_0,r178_1,r178_2,r178_3,r178_4,Bool.and_self]

end Spencer.Empirical.A269673
