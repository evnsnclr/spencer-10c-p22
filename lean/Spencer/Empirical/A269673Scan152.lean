import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel019

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l152_0 : check priceData P152 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l152_1 : check priceData P152 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l152_2 : check priceData P152 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft152 : checked priceData P152 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l152_0,l152_1,l152_2,Bool.and_self]

private theorem r152_0 : check priceData P152 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r152_1 : check priceData P152 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r152_2 : check priceData P152 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight152 : checked priceData P152 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r152_0,r152_1,r152_2,Bool.and_self]

end Spencer.Empirical.A269673
