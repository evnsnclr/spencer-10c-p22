import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel025

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l202_0 : check priceData P202 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l202_1 : check priceData P202 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l202_2 : check priceData P202 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft202 : checked priceData P202 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l202_0,l202_1,l202_2,Bool.and_self]

private theorem r202_0 : check priceData P202 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r202_1 : check priceData P202 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r202_2 : check priceData P202 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight202 : checked priceData P202 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r202_0,r202_1,r202_2,Bool.and_self]

end Spencer.Empirical.A269673
