import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel012

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l102_0 : check priceData P102 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l102_1 : check priceData P102 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l102_2 : check priceData P102 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l102_3 : check priceData P102 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l102_4 : check priceData P102 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l102_5 : check priceData P102 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l102_6 : check priceData P102 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft102 : checked priceData P102 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l102_0,l102_1,l102_2,l102_3,l102_4,l102_5,l102_6,Bool.and_self]

private theorem r102_0 : check priceData P102 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r102_1 : check priceData P102 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r102_2 : check priceData P102 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r102_3 : check priceData P102 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r102_4 : check priceData P102 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r102_5 : check priceData P102 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r102_6 : check priceData P102 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight102 : checked priceData P102 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r102_0,r102_1,r102_2,r102_3,r102_4,r102_5,r102_6,Bool.and_self]

end Spencer.Empirical.A269673
