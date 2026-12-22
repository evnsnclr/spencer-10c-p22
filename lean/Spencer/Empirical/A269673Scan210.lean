import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel026

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l210_0 : check priceData P210 767 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l210_1 : check priceData P210 767 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l210_2 : check priceData P210 767 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l210_3 : check priceData P210 767 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l210_4 : check priceData P210 767 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l210_5 : check priceData P210 767 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l210_6 : check priceData P210 767 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft210 : checked priceData P210 767 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l210_0,l210_1,l210_2,l210_3,l210_4,l210_5,l210_6,Bool.and_self]

private theorem r210_0 : check priceData P210 767 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r210_1 : check priceData P210 767 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r210_2 : check priceData P210 767 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r210_3 : check priceData P210 767 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r210_4 : check priceData P210 767 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r210_5 : check priceData P210 767 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r210_6 : check priceData P210 767 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight210 : checked priceData P210 767 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r210_0,r210_1,r210_2,r210_3,r210_4,r210_5,r210_6,Bool.and_self]

end Spencer.Empirical.A269673
