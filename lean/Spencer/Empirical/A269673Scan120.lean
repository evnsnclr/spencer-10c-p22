import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel015

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l120_0 : check priceData P120 703 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l120_1 : check priceData P120 703 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l120_2 : check priceData P120 703 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l120_3 : check priceData P120 703 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l120_4 : check priceData P120 703 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft120 : checked priceData P120 703 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l120_0,l120_1,l120_2,l120_3,l120_4,Bool.and_self]

private theorem r120_0 : check priceData P120 703 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r120_1 : check priceData P120 703 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r120_2 : check priceData P120 703 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r120_3 : check priceData P120 703 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r120_4 : check priceData P120 703 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight120 : checked priceData P120 703 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r120_0,r120_1,r120_2,r120_3,r120_4,Bool.and_self]

end Spencer.Empirical.A269673
