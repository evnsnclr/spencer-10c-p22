import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel013

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l106_0 : check priceData P106 735 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l106_1 : check priceData P106 735 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l106_2 : check priceData P106 735 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l106_3 : check priceData P106 735 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l106_4 : check priceData P106 735 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l106_5 : check priceData P106 735 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l106_6 : check priceData P106 735 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft106 : checked priceData P106 735 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l106_0,l106_1,l106_2,l106_3,l106_4,l106_5,l106_6,Bool.and_self]

private theorem r106_0 : check priceData P106 735 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r106_1 : check priceData P106 735 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r106_2 : check priceData P106 735 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r106_3 : check priceData P106 735 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r106_4 : check priceData P106 735 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r106_5 : check priceData P106 735 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r106_6 : check priceData P106 735 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight106 : checked priceData P106 735 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r106_0,r106_1,r106_2,r106_3,r106_4,r106_5,r106_6,Bool.and_self]

end Spencer.Empirical.A269673
