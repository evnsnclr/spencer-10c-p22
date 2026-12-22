import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel041

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l329_0 : check priceData P329 703 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l329_1 : check priceData P329 703 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l329_2 : check priceData P329 703 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l329_3 : check priceData P329 703 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft329 : checked priceData P329 703 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l329_0,l329_1,l329_2,l329_3,Bool.and_self]

private theorem r329_0 : check priceData P329 703 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r329_1 : check priceData P329 703 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r329_2 : check priceData P329 703 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r329_3 : check priceData P329 703 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight329 : checked priceData P329 703 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r329_0,r329_1,r329_2,r329_3,Bool.and_self]

end Spencer.Empirical.A269673
