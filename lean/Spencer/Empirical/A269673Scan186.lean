import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel023

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l186_0 : check priceData P186 799 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l186_1 : check priceData P186 799 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l186_2 : check priceData P186 799 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l186_3 : check priceData P186 799 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l186_4 : check priceData P186 799 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l186_5 : check priceData P186 799 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l186_6 : check priceData P186 799 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft186 : checked priceData P186 799 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l186_0,l186_1,l186_2,l186_3,l186_4,l186_5,l186_6,Bool.and_self]

private theorem r186_0 : check priceData P186 799 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r186_1 : check priceData P186 799 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r186_2 : check priceData P186 799 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r186_3 : check priceData P186 799 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r186_4 : check priceData P186 799 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r186_5 : check priceData P186 799 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r186_6 : check priceData P186 799 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight186 : checked priceData P186 799 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r186_0,r186_1,r186_2,r186_3,r186_4,r186_5,r186_6,Bool.and_self]

end Spencer.Empirical.A269673
