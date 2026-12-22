import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l323_0 : check priceData P323 767 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l323_1 : check priceData P323 767 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l323_2 : check priceData P323 767 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l323_3 : check priceData P323 767 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft323 : checked priceData P323 767 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l323_0,l323_1,l323_2,l323_3,Bool.and_self]

private theorem r323_0 : check priceData P323 767 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r323_1 : check priceData P323 767 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r323_2 : check priceData P323 767 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r323_3 : check priceData P323 767 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight323 : checked priceData P323 767 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r323_0,r323_1,r323_2,r323_3,Bool.and_self]

end Spencer.Empirical.A269673
