import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel035

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l287_0 : check priceData P287 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l287_1 : check priceData P287 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l287_2 : check priceData P287 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft287 : checked priceData P287 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l287_0,l287_1,l287_2,Bool.and_self]

private theorem r287_0 : check priceData P287 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r287_1 : check priceData P287 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r287_2 : check priceData P287 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight287 : checked priceData P287 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r287_0,r287_1,r287_2,Bool.and_self]

end Spencer.Empirical.A269673
