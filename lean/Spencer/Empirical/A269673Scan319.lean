import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel039

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l319_0 : check priceData P319 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l319_1 : check priceData P319 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l319_2 : check priceData P319 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l319_3 : check priceData P319 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft319 : checked priceData P319 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l319_0,l319_1,l319_2,l319_3,Bool.and_self]

private theorem r319_0 : check priceData P319 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r319_1 : check priceData P319 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r319_2 : check priceData P319 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r319_3 : check priceData P319 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight319 : checked priceData P319 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r319_0,r319_1,r319_2,r319_3,Bool.and_self]

end Spencer.Empirical.A269673
