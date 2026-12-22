import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel030

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l243_0 : check priceData P243 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l243_1 : check priceData P243 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l243_2 : check priceData P243 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft243 : checked priceData P243 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l243_0,l243_1,l243_2,Bool.and_self]

private theorem r243_0 : check priceData P243 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r243_1 : check priceData P243 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r243_2 : check priceData P243 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight243 : checked priceData P243 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r243_0,r243_1,r243_2,Bool.and_self]

end Spencer.Empirical.A269673
