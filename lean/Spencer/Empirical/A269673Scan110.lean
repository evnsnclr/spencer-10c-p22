import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel013

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l110_0 : check priceData P110 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l110_1 : check priceData P110 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l110_2 : check priceData P110 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft110 : checked priceData P110 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l110_0,l110_1,l110_2,Bool.and_self]

private theorem r110_0 : check priceData P110 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r110_1 : check priceData P110 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r110_2 : check priceData P110 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight110 : checked priceData P110 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r110_0,r110_1,r110_2,Bool.and_self]

end Spencer.Empirical.A269673
