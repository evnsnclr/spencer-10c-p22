import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel014

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l113_0 : check priceData P113 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l113_1 : check priceData P113 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l113_2 : check priceData P113 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft113 : checked priceData P113 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l113_0,l113_1,l113_2,Bool.and_self]

private theorem r113_0 : check priceData P113 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r113_1 : check priceData P113 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r113_2 : check priceData P113 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight113 : checked priceData P113 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r113_0,r113_1,r113_2,Bool.and_self]

end Spencer.Empirical.A269673
