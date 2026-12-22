import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel035

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l284_0 : check priceData P284 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l284_1 : check priceData P284 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l284_2 : check priceData P284 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft284 : checked priceData P284 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l284_0,l284_1,l284_2,Bool.and_self]

private theorem r284_0 : check priceData P284 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r284_1 : check priceData P284 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r284_2 : check priceData P284 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight284 : checked priceData P284 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r284_0,r284_1,r284_2,Bool.and_self]

end Spencer.Empirical.A269673
