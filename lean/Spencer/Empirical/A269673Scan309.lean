import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel038

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l309_0 : check priceData P309 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l309_1 : check priceData P309 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l309_2 : check priceData P309 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l309_3 : check priceData P309 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft309 : checked priceData P309 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l309_0,l309_1,l309_2,l309_3,Bool.and_self]

private theorem r309_0 : check priceData P309 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r309_1 : check priceData P309 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r309_2 : check priceData P309 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r309_3 : check priceData P309 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight309 : checked priceData P309 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r309_0,r309_1,r309_2,r309_3,Bool.and_self]

end Spencer.Empirical.A269673
