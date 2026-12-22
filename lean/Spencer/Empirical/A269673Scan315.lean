import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel039

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l315_0 : check priceData P315 767 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l315_1 : check priceData P315 767 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l315_2 : check priceData P315 767 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l315_3 : check priceData P315 767 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft315 : checked priceData P315 767 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l315_0,l315_1,l315_2,l315_3,Bool.and_self]

private theorem r315_0 : check priceData P315 767 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r315_1 : check priceData P315 767 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r315_2 : check priceData P315 767 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r315_3 : check priceData P315 767 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight315 : checked priceData P315 767 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r315_0,r315_1,r315_2,r315_3,Bool.and_self]

end Spencer.Empirical.A269673
