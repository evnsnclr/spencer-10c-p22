import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l327_0 : check priceData P327 767 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l327_1 : check priceData P327 767 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l327_2 : check priceData P327 767 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l327_3 : check priceData P327 767 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft327 : checked priceData P327 767 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l327_0,l327_1,l327_2,l327_3,Bool.and_self]

private theorem r327_0 : check priceData P327 767 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r327_1 : check priceData P327 767 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r327_2 : check priceData P327 767 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r327_3 : check priceData P327 767 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight327 : checked priceData P327 767 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r327_0,r327_1,r327_2,r327_3,Bool.and_self]

end Spencer.Empirical.A269673
