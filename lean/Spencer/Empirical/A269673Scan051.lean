import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel006

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l051_0 : check priceData P051 703 23 16 12 .left .left 9 0 = true := by decide +kernel
private theorem l051_1 : check priceData P051 703 23 16 12 .left .left 9 1 = true := by decide +kernel
private theorem l051_2 : check priceData P051 703 23 16 12 .left .left 9 2 = true := by decide +kernel
private theorem l051_3 : check priceData P051 703 23 16 12 .left .left 9 3 = true := by decide +kernel
private theorem l051_4 : check priceData P051 703 23 16 12 .left .left 9 4 = true := by decide +kernel
private theorem l051_5 : check priceData P051 703 23 16 12 .left .left 9 5 = true := by decide +kernel
private theorem l051_6 : check priceData P051 703 23 16 12 .left .left 9 6 = true := by decide +kernel
private theorem l051_7 : check priceData P051 703 23 16 12 .left .left 9 7 = true := by decide +kernel
private theorem l051_8 : check priceData P051 703 23 16 12 .left .left 9 8 = true := by decide +kernel

theorem checkedLeft051 : checked priceData P051 703 23 16 12 .left .left 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    l051_0,l051_1,l051_2,l051_3,l051_4,l051_5,l051_6,l051_7,l051_8,Bool.and_self]

private theorem r051_0 : check priceData P051 703 23 16 12 .right .plain 9 0 = true := by decide +kernel
private theorem r051_1 : check priceData P051 703 23 16 12 .right .plain 9 1 = true := by decide +kernel
private theorem r051_2 : check priceData P051 703 23 16 12 .right .plain 9 2 = true := by decide +kernel
private theorem r051_3 : check priceData P051 703 23 16 12 .right .plain 9 3 = true := by decide +kernel
private theorem r051_4 : check priceData P051 703 23 16 12 .right .plain 9 4 = true := by decide +kernel
private theorem r051_5 : check priceData P051 703 23 16 12 .right .plain 9 5 = true := by decide +kernel
private theorem r051_6 : check priceData P051 703 23 16 12 .right .plain 9 6 = true := by decide +kernel
private theorem r051_7 : check priceData P051 703 23 16 12 .right .plain 9 7 = true := by decide +kernel
private theorem r051_8 : check priceData P051 703 23 16 12 .right .plain 9 8 = true := by decide +kernel

theorem checkedRight051 : checked priceData P051 703 23 16 12 .right .plain 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    r051_0,r051_1,r051_2,r051_3,r051_4,r051_5,r051_6,r051_7,r051_8,Bool.and_self]

end Spencer.Empirical.A269673
