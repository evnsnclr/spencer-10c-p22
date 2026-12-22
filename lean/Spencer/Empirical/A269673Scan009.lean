import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel001

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l009_0 : check priceData P009 767 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l009_1 : check priceData P009 767 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l009_2 : check priceData P009 767 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l009_3 : check priceData P009 767 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft009 : checked priceData P009 767 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l009_0,l009_1,l009_2,l009_3,Bool.and_self]

private theorem r009_0 : check priceData P009 767 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r009_1 : check priceData P009 767 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r009_2 : check priceData P009 767 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r009_3 : check priceData P009 767 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight009 : checked priceData P009 767 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r009_0,r009_1,r009_2,r009_3,Bool.and_self]

end Spencer.Empirical.A269673
