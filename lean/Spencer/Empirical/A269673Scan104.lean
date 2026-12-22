import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel013

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l104_0 : check priceData P104 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l104_1 : check priceData P104 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l104_2 : check priceData P104 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l104_3 : check priceData P104 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l104_4 : check priceData P104 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l104_5 : check priceData P104 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l104_6 : check priceData P104 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft104 : checked priceData P104 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l104_0,l104_1,l104_2,l104_3,l104_4,l104_5,l104_6,Bool.and_self]

private theorem r104_0 : check priceData P104 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r104_1 : check priceData P104 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r104_2 : check priceData P104 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r104_3 : check priceData P104 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r104_4 : check priceData P104 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r104_5 : check priceData P104 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r104_6 : check priceData P104 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight104 : checked priceData P104 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r104_0,r104_1,r104_2,r104_3,r104_4,r104_5,r104_6,Bool.and_self]

end Spencer.Empirical.A269673
