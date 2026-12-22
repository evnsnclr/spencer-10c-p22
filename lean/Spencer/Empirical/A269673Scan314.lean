import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel039

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l314_0 : check priceData P314 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l314_1 : check priceData P314 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l314_2 : check priceData P314 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l314_3 : check priceData P314 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft314 : checked priceData P314 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l314_0,l314_1,l314_2,l314_3,Bool.and_self]

private theorem r314_0 : check priceData P314 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r314_1 : check priceData P314 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r314_2 : check priceData P314 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r314_3 : check priceData P314 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight314 : checked priceData P314 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r314_0,r314_1,r314_2,r314_3,Bool.and_self]

end Spencer.Empirical.A269673
