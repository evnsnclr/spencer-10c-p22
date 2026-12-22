import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel012

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l101_0 : check priceData P101 735 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l101_1 : check priceData P101 735 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l101_2 : check priceData P101 735 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l101_3 : check priceData P101 735 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l101_4 : check priceData P101 735 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l101_5 : check priceData P101 735 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l101_6 : check priceData P101 735 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft101 : checked priceData P101 735 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l101_0,l101_1,l101_2,l101_3,l101_4,l101_5,l101_6,Bool.and_self]

private theorem r101_0 : check priceData P101 735 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r101_1 : check priceData P101 735 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r101_2 : check priceData P101 735 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r101_3 : check priceData P101 735 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r101_4 : check priceData P101 735 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r101_5 : check priceData P101 735 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r101_6 : check priceData P101 735 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight101 : checked priceData P101 735 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r101_0,r101_1,r101_2,r101_3,r101_4,r101_5,r101_6,Bool.and_self]

end Spencer.Empirical.A269673
