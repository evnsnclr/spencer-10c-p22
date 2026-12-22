import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel035

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l280_0 : check priceData P280 735 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l280_1 : check priceData P280 735 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l280_2 : check priceData P280 735 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft280 : checked priceData P280 735 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l280_0,l280_1,l280_2,Bool.and_self]

private theorem r280_0 : check priceData P280 735 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r280_1 : check priceData P280 735 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r280_2 : check priceData P280 735 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight280 : checked priceData P280 735 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r280_0,r280_1,r280_2,Bool.and_self]

end Spencer.Empirical.A269673
