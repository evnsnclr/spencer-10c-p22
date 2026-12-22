import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel019

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l156_0 : check priceData P156 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l156_1 : check priceData P156 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l156_2 : check priceData P156 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l156_3 : check priceData P156 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l156_4 : check priceData P156 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft156 : checked priceData P156 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l156_0,l156_1,l156_2,l156_3,l156_4,Bool.and_self]

private theorem r156_0 : check priceData P156 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r156_1 : check priceData P156 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r156_2 : check priceData P156 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r156_3 : check priceData P156 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r156_4 : check priceData P156 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight156 : checked priceData P156 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r156_0,r156_1,r156_2,r156_3,r156_4,Bool.and_self]

end Spencer.Empirical.A269673
