import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel004

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l039_0 : check priceData P039 767 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l039_1 : check priceData P039 767 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l039_2 : check priceData P039 767 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l039_3 : check priceData P039 767 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l039_4 : check priceData P039 767 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft039 : checked priceData P039 767 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l039_0,l039_1,l039_2,l039_3,l039_4,Bool.and_self]

private theorem r039_0 : check priceData P039 767 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r039_1 : check priceData P039 767 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r039_2 : check priceData P039 767 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r039_3 : check priceData P039 767 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r039_4 : check priceData P039 767 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight039 : checked priceData P039 767 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r039_0,r039_1,r039_2,r039_3,r039_4,Bool.and_self]

end Spencer.Empirical.A269673
