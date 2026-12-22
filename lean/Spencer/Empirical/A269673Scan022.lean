import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel002

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l022_0 : check priceData P022 735 23 15 12 .left .left 6 0 = true := by decide +kernel
private theorem l022_1 : check priceData P022 735 23 15 12 .left .left 6 1 = true := by decide +kernel
private theorem l022_2 : check priceData P022 735 23 15 12 .left .left 6 2 = true := by decide +kernel
private theorem l022_3 : check priceData P022 735 23 15 12 .left .left 6 3 = true := by decide +kernel
private theorem l022_4 : check priceData P022 735 23 15 12 .left .left 6 4 = true := by decide +kernel
private theorem l022_5 : check priceData P022 735 23 15 12 .left .left 6 5 = true := by decide +kernel

theorem checkedLeft022 : checked priceData P022 735 23 15 12 .left .left 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    l022_0,l022_1,l022_2,l022_3,l022_4,l022_5,Bool.and_self]

private theorem r022_0 : check priceData P022 735 23 15 12 .right .plain 6 0 = true := by decide +kernel
private theorem r022_1 : check priceData P022 735 23 15 12 .right .plain 6 1 = true := by decide +kernel
private theorem r022_2 : check priceData P022 735 23 15 12 .right .plain 6 2 = true := by decide +kernel
private theorem r022_3 : check priceData P022 735 23 15 12 .right .plain 6 3 = true := by decide +kernel
private theorem r022_4 : check priceData P022 735 23 15 12 .right .plain 6 4 = true := by decide +kernel
private theorem r022_5 : check priceData P022 735 23 15 12 .right .plain 6 5 = true := by decide +kernel

theorem checkedRight022 : checked priceData P022 735 23 15 12 .right .plain 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    r022_0,r022_1,r022_2,r022_3,r022_4,r022_5,Bool.and_self]

end Spencer.Empirical.A269673
