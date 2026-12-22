import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel015

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l121_0 : check priceData P121 735 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l121_1 : check priceData P121 735 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l121_2 : check priceData P121 735 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l121_3 : check priceData P121 735 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l121_4 : check priceData P121 735 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l121_5 : check priceData P121 735 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l121_6 : check priceData P121 735 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft121 : checked priceData P121 735 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l121_0,l121_1,l121_2,l121_3,l121_4,l121_5,l121_6,Bool.and_self]

private theorem r121_0 : check priceData P121 735 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r121_1 : check priceData P121 735 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r121_2 : check priceData P121 735 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r121_3 : check priceData P121 735 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r121_4 : check priceData P121 735 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r121_5 : check priceData P121 735 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r121_6 : check priceData P121 735 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight121 : checked priceData P121 735 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r121_0,r121_1,r121_2,r121_3,r121_4,r121_5,r121_6,Bool.and_self]

end Spencer.Empirical.A269673
