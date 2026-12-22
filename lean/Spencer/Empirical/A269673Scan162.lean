import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel020

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l162_0 : check priceData P162 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l162_1 : check priceData P162 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l162_2 : check priceData P162 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l162_3 : check priceData P162 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l162_4 : check priceData P162 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l162_5 : check priceData P162 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l162_6 : check priceData P162 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft162 : checked priceData P162 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l162_0,l162_1,l162_2,l162_3,l162_4,l162_5,l162_6,Bool.and_self]

private theorem r162_0 : check priceData P162 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r162_1 : check priceData P162 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r162_2 : check priceData P162 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r162_3 : check priceData P162 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r162_4 : check priceData P162 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r162_5 : check priceData P162 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r162_6 : check priceData P162 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight162 : checked priceData P162 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r162_0,r162_1,r162_2,r162_3,r162_4,r162_5,r162_6,Bool.and_self]

end Spencer.Empirical.A269673
