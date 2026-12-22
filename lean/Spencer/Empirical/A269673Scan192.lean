import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel024

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l192_0 : check priceData P192 543 23 14 12 .left .left 2 0 = true := by decide +kernel
private theorem l192_1 : check priceData P192 543 23 14 12 .left .left 2 1 = true := by decide +kernel

theorem checkedLeft192 : checked priceData P192 543 23 14 12 .left .left 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    l192_0,l192_1,Bool.and_self]

private theorem r192_0 : check priceData P192 543 23 14 12 .right .plain 2 0 = true := by decide +kernel
private theorem r192_1 : check priceData P192 543 23 14 12 .right .plain 2 1 = true := by decide +kernel

theorem checkedRight192 : checked priceData P192 543 23 14 12 .right .plain 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    r192_0,r192_1,Bool.and_self]

end Spencer.Empirical.A269673
