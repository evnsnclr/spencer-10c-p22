import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel003

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l024_0 : check priceData P024 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l024_1 : check priceData P024 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l024_2 : check priceData P024 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l024_3 : check priceData P024 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft024 : checked priceData P024 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l024_0,l024_1,l024_2,l024_3,Bool.and_self]

private theorem r024_0 : check priceData P024 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r024_1 : check priceData P024 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r024_2 : check priceData P024 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r024_3 : check priceData P024 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight024 : checked priceData P024 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r024_0,r024_1,r024_2,r024_3,Bool.and_self]

end Spencer.Empirical.A269673
