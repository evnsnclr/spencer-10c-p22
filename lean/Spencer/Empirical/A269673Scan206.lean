import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel025

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l206_0 : check priceData P206 767 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l206_1 : check priceData P206 767 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l206_2 : check priceData P206 767 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l206_3 : check priceData P206 767 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l206_4 : check priceData P206 767 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l206_5 : check priceData P206 767 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l206_6 : check priceData P206 767 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft206 : checked priceData P206 767 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l206_0,l206_1,l206_2,l206_3,l206_4,l206_5,l206_6,Bool.and_self]

private theorem r206_0 : check priceData P206 767 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r206_1 : check priceData P206 767 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r206_2 : check priceData P206 767 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r206_3 : check priceData P206 767 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r206_4 : check priceData P206 767 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r206_5 : check priceData P206 767 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r206_6 : check priceData P206 767 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight206 : checked priceData P206 767 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r206_0,r206_1,r206_2,r206_3,r206_4,r206_5,r206_6,Bool.and_self]

end Spencer.Empirical.A269673
