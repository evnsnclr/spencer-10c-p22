import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel017

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l142_0 : check priceData P142 735 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l142_1 : check priceData P142 735 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l142_2 : check priceData P142 735 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l142_3 : check priceData P142 735 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l142_4 : check priceData P142 735 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l142_5 : check priceData P142 735 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l142_6 : check priceData P142 735 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft142 : checked priceData P142 735 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l142_0,l142_1,l142_2,l142_3,l142_4,l142_5,l142_6,Bool.and_self]

private theorem r142_0 : check priceData P142 735 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r142_1 : check priceData P142 735 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r142_2 : check priceData P142 735 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r142_3 : check priceData P142 735 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r142_4 : check priceData P142 735 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r142_5 : check priceData P142 735 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r142_6 : check priceData P142 735 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight142 : checked priceData P142 735 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r142_0,r142_1,r142_2,r142_3,r142_4,r142_5,r142_6,Bool.and_self]

end Spencer.Empirical.A269673
