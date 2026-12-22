import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel014

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l114_0 : check priceData P114 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l114_1 : check priceData P114 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l114_2 : check priceData P114 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l114_3 : check priceData P114 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l114_4 : check priceData P114 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l114_5 : check priceData P114 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l114_6 : check priceData P114 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft114 : checked priceData P114 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l114_0,l114_1,l114_2,l114_3,l114_4,l114_5,l114_6,Bool.and_self]

private theorem r114_0 : check priceData P114 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r114_1 : check priceData P114 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r114_2 : check priceData P114 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r114_3 : check priceData P114 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r114_4 : check priceData P114 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r114_5 : check priceData P114 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r114_6 : check priceData P114 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight114 : checked priceData P114 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r114_0,r114_1,r114_2,r114_3,r114_4,r114_5,r114_6,Bool.and_self]

end Spencer.Empirical.A269673
