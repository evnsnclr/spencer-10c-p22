import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel026

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l213_0 : check priceData P213 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l213_1 : check priceData P213 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l213_2 : check priceData P213 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l213_3 : check priceData P213 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l213_4 : check priceData P213 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l213_5 : check priceData P213 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l213_6 : check priceData P213 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft213 : checked priceData P213 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l213_0,l213_1,l213_2,l213_3,l213_4,l213_5,l213_6,Bool.and_self]

private theorem r213_0 : check priceData P213 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r213_1 : check priceData P213 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r213_2 : check priceData P213 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r213_3 : check priceData P213 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r213_4 : check priceData P213 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r213_5 : check priceData P213 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r213_6 : check priceData P213 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight213 : checked priceData P213 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r213_0,r213_1,r213_2,r213_3,r213_4,r213_5,r213_6,Bool.and_self]

end Spencer.Empirical.A269673
