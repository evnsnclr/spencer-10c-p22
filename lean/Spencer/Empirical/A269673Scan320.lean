import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l320_0 : check priceData P320 767 23 15 12 .left .left 6 0 = true := by decide +kernel
private theorem l320_1 : check priceData P320 767 23 15 12 .left .left 6 1 = true := by decide +kernel
private theorem l320_2 : check priceData P320 767 23 15 12 .left .left 6 2 = true := by decide +kernel
private theorem l320_3 : check priceData P320 767 23 15 12 .left .left 6 3 = true := by decide +kernel
private theorem l320_4 : check priceData P320 767 23 15 12 .left .left 6 4 = true := by decide +kernel
private theorem l320_5 : check priceData P320 767 23 15 12 .left .left 6 5 = true := by decide +kernel

theorem checkedLeft320 : checked priceData P320 767 23 15 12 .left .left 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    l320_0,l320_1,l320_2,l320_3,l320_4,l320_5,Bool.and_self]

private theorem r320_0 : check priceData P320 767 23 15 12 .right .plain 6 0 = true := by decide +kernel
private theorem r320_1 : check priceData P320 767 23 15 12 .right .plain 6 1 = true := by decide +kernel
private theorem r320_2 : check priceData P320 767 23 15 12 .right .plain 6 2 = true := by decide +kernel
private theorem r320_3 : check priceData P320 767 23 15 12 .right .plain 6 3 = true := by decide +kernel
private theorem r320_4 : check priceData P320 767 23 15 12 .right .plain 6 4 = true := by decide +kernel
private theorem r320_5 : check priceData P320 767 23 15 12 .right .plain 6 5 = true := by decide +kernel

theorem checkedRight320 : checked priceData P320 767 23 15 12 .right .plain 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    r320_0,r320_1,r320_2,r320_3,r320_4,r320_5,Bool.and_self]

end Spencer.Empirical.A269673
