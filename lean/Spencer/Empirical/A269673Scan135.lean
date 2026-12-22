import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel016

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l135_0 : check priceData P135 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l135_1 : check priceData P135 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l135_2 : check priceData P135 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l135_3 : check priceData P135 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l135_4 : check priceData P135 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft135 : checked priceData P135 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l135_0,l135_1,l135_2,l135_3,l135_4,Bool.and_self]

private theorem r135_0 : check priceData P135 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r135_1 : check priceData P135 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r135_2 : check priceData P135 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r135_3 : check priceData P135 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r135_4 : check priceData P135 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight135 : checked priceData P135 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r135_0,r135_1,r135_2,r135_3,r135_4,Bool.and_self]

end Spencer.Empirical.A269673
