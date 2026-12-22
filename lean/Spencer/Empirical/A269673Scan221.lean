import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel027

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l221_0 : check priceData P221 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l221_1 : check priceData P221 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l221_2 : check priceData P221 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l221_3 : check priceData P221 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l221_4 : check priceData P221 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l221_5 : check priceData P221 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l221_6 : check priceData P221 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft221 : checked priceData P221 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l221_0,l221_1,l221_2,l221_3,l221_4,l221_5,l221_6,Bool.and_self]

private theorem r221_0 : check priceData P221 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r221_1 : check priceData P221 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r221_2 : check priceData P221 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r221_3 : check priceData P221 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r221_4 : check priceData P221 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r221_5 : check priceData P221 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r221_6 : check priceData P221 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight221 : checked priceData P221 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r221_0,r221_1,r221_2,r221_3,r221_4,r221_5,r221_6,Bool.and_self]

end Spencer.Empirical.A269673
