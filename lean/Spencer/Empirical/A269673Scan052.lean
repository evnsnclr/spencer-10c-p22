import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel006

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l052_0 : check priceData P052 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l052_1 : check priceData P052 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l052_2 : check priceData P052 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l052_3 : check priceData P052 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l052_4 : check priceData P052 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft052 : checked priceData P052 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l052_0,l052_1,l052_2,l052_3,l052_4,Bool.and_self]

private theorem r052_0 : check priceData P052 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r052_1 : check priceData P052 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r052_2 : check priceData P052 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r052_3 : check priceData P052 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r052_4 : check priceData P052 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight052 : checked priceData P052 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r052_0,r052_1,r052_2,r052_3,r052_4,Bool.and_self]

end Spencer.Empirical.A269673
