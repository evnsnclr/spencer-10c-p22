import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel024

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l199_0 : check priceData P199 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l199_1 : check priceData P199 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l199_2 : check priceData P199 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft199 : checked priceData P199 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l199_0,l199_1,l199_2,Bool.and_self]

private theorem r199_0 : check priceData P199 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r199_1 : check priceData P199 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r199_2 : check priceData P199 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight199 : checked priceData P199 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r199_0,r199_1,r199_2,Bool.and_self]

end Spencer.Empirical.A269673
