import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel013

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l105_0 : check priceData P105 735 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l105_1 : check priceData P105 735 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l105_2 : check priceData P105 735 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l105_3 : check priceData P105 735 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l105_4 : check priceData P105 735 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l105_5 : check priceData P105 735 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l105_6 : check priceData P105 735 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft105 : checked priceData P105 735 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l105_0,l105_1,l105_2,l105_3,l105_4,l105_5,l105_6,Bool.and_self]

private theorem r105_0 : check priceData P105 735 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r105_1 : check priceData P105 735 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r105_2 : check priceData P105 735 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r105_3 : check priceData P105 735 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r105_4 : check priceData P105 735 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r105_5 : check priceData P105 735 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r105_6 : check priceData P105 735 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight105 : checked priceData P105 735 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r105_0,r105_1,r105_2,r105_3,r105_4,r105_5,r105_6,Bool.and_self]

end Spencer.Empirical.A269673
