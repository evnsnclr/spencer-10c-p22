import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel029

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l233_0 : check priceData P233 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l233_1 : check priceData P233 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l233_2 : check priceData P233 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l233_3 : check priceData P233 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l233_4 : check priceData P233 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft233 : checked priceData P233 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l233_0,l233_1,l233_2,l233_3,l233_4,Bool.and_self]

private theorem r233_0 : check priceData P233 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r233_1 : check priceData P233 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r233_2 : check priceData P233 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r233_3 : check priceData P233 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r233_4 : check priceData P233 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight233 : checked priceData P233 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r233_0,r233_1,r233_2,r233_3,r233_4,Bool.and_self]

end Spencer.Empirical.A269673
