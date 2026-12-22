import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel006

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l048_0 : check priceData P048 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l048_1 : check priceData P048 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l048_2 : check priceData P048 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft048 : checked priceData P048 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l048_0,l048_1,l048_2,Bool.and_self]

private theorem r048_0 : check priceData P048 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r048_1 : check priceData P048 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r048_2 : check priceData P048 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight048 : checked priceData P048 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r048_0,r048_1,r048_2,Bool.and_self]

end Spencer.Empirical.A269673
