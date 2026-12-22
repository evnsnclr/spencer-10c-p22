import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l325_0 : check priceData P325 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l325_1 : check priceData P325 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l325_2 : check priceData P325 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l325_3 : check priceData P325 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft325 : checked priceData P325 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l325_0,l325_1,l325_2,l325_3,Bool.and_self]

private theorem r325_0 : check priceData P325 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r325_1 : check priceData P325 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r325_2 : check priceData P325 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r325_3 : check priceData P325 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight325 : checked priceData P325 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r325_0,r325_1,r325_2,r325_3,Bool.and_self]

end Spencer.Empirical.A269673
