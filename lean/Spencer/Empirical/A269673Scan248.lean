import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel031

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l248_0 : check priceData P248 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l248_1 : check priceData P248 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l248_2 : check priceData P248 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft248 : checked priceData P248 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l248_0,l248_1,l248_2,Bool.and_self]

private theorem r248_0 : check priceData P248 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r248_1 : check priceData P248 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r248_2 : check priceData P248 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight248 : checked priceData P248 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r248_0,r248_1,r248_2,Bool.and_self]

end Spencer.Empirical.A269673
