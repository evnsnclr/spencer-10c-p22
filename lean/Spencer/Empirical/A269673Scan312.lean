import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel039

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l312_0 : check priceData P312 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l312_1 : check priceData P312 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l312_2 : check priceData P312 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l312_3 : check priceData P312 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft312 : checked priceData P312 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l312_0,l312_1,l312_2,l312_3,Bool.and_self]

private theorem r312_0 : check priceData P312 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r312_1 : check priceData P312 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r312_2 : check priceData P312 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r312_3 : check priceData P312 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight312 : checked priceData P312 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r312_0,r312_1,r312_2,r312_3,Bool.and_self]

end Spencer.Empirical.A269673
