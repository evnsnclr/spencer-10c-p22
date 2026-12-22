import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel003

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l027_0 : check priceData P027 735 23 15 12 .left .left 6 0 = true := by decide +kernel
private theorem l027_1 : check priceData P027 735 23 15 12 .left .left 6 1 = true := by decide +kernel
private theorem l027_2 : check priceData P027 735 23 15 12 .left .left 6 2 = true := by decide +kernel
private theorem l027_3 : check priceData P027 735 23 15 12 .left .left 6 3 = true := by decide +kernel
private theorem l027_4 : check priceData P027 735 23 15 12 .left .left 6 4 = true := by decide +kernel
private theorem l027_5 : check priceData P027 735 23 15 12 .left .left 6 5 = true := by decide +kernel

theorem checkedLeft027 : checked priceData P027 735 23 15 12 .left .left 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    l027_0,l027_1,l027_2,l027_3,l027_4,l027_5,Bool.and_self]

private theorem r027_0 : check priceData P027 735 23 15 12 .right .plain 6 0 = true := by decide +kernel
private theorem r027_1 : check priceData P027 735 23 15 12 .right .plain 6 1 = true := by decide +kernel
private theorem r027_2 : check priceData P027 735 23 15 12 .right .plain 6 2 = true := by decide +kernel
private theorem r027_3 : check priceData P027 735 23 15 12 .right .plain 6 3 = true := by decide +kernel
private theorem r027_4 : check priceData P027 735 23 15 12 .right .plain 6 4 = true := by decide +kernel
private theorem r027_5 : check priceData P027 735 23 15 12 .right .plain 6 5 = true := by decide +kernel

theorem checkedRight027 : checked priceData P027 735 23 15 12 .right .plain 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    r027_0,r027_1,r027_2,r027_3,r027_4,r027_5,Bool.and_self]

end Spencer.Empirical.A269673
