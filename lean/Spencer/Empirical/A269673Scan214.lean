import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel026

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l214_0 : check priceData P214 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l214_1 : check priceData P214 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l214_2 : check priceData P214 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l214_3 : check priceData P214 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l214_4 : check priceData P214 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l214_5 : check priceData P214 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l214_6 : check priceData P214 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft214 : checked priceData P214 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l214_0,l214_1,l214_2,l214_3,l214_4,l214_5,l214_6,Bool.and_self]

private theorem r214_0 : check priceData P214 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r214_1 : check priceData P214 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r214_2 : check priceData P214 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r214_3 : check priceData P214 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r214_4 : check priceData P214 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r214_5 : check priceData P214 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r214_6 : check priceData P214 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight214 : checked priceData P214 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r214_0,r214_1,r214_2,r214_3,r214_4,r214_5,r214_6,Bool.and_self]

end Spencer.Empirical.A269673
