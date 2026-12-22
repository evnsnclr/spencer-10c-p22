import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel017

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l143_0 : check priceData P143 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l143_1 : check priceData P143 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l143_2 : check priceData P143 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l143_3 : check priceData P143 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l143_4 : check priceData P143 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft143 : checked priceData P143 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l143_0,l143_1,l143_2,l143_3,l143_4,Bool.and_self]

private theorem r143_0 : check priceData P143 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r143_1 : check priceData P143 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r143_2 : check priceData P143 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r143_3 : check priceData P143 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r143_4 : check priceData P143 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight143 : checked priceData P143 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r143_0,r143_1,r143_2,r143_3,r143_4,Bool.and_self]

end Spencer.Empirical.A269673
