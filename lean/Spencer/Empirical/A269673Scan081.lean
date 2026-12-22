import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel010

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l081_0 : check priceData P081 703 23 16 12 .left .left 9 0 = true := by decide +kernel
private theorem l081_1 : check priceData P081 703 23 16 12 .left .left 9 1 = true := by decide +kernel
private theorem l081_2 : check priceData P081 703 23 16 12 .left .left 9 2 = true := by decide +kernel
private theorem l081_3 : check priceData P081 703 23 16 12 .left .left 9 3 = true := by decide +kernel
private theorem l081_4 : check priceData P081 703 23 16 12 .left .left 9 4 = true := by decide +kernel
private theorem l081_5 : check priceData P081 703 23 16 12 .left .left 9 5 = true := by decide +kernel
private theorem l081_6 : check priceData P081 703 23 16 12 .left .left 9 6 = true := by decide +kernel
private theorem l081_7 : check priceData P081 703 23 16 12 .left .left 9 7 = true := by decide +kernel
private theorem l081_8 : check priceData P081 703 23 16 12 .left .left 9 8 = true := by decide +kernel

theorem checkedLeft081 : checked priceData P081 703 23 16 12 .left .left 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    l081_0,l081_1,l081_2,l081_3,l081_4,l081_5,l081_6,l081_7,l081_8,Bool.and_self]

private theorem r081_0 : check priceData P081 703 23 16 12 .right .plain 9 0 = true := by decide +kernel
private theorem r081_1 : check priceData P081 703 23 16 12 .right .plain 9 1 = true := by decide +kernel
private theorem r081_2 : check priceData P081 703 23 16 12 .right .plain 9 2 = true := by decide +kernel
private theorem r081_3 : check priceData P081 703 23 16 12 .right .plain 9 3 = true := by decide +kernel
private theorem r081_4 : check priceData P081 703 23 16 12 .right .plain 9 4 = true := by decide +kernel
private theorem r081_5 : check priceData P081 703 23 16 12 .right .plain 9 5 = true := by decide +kernel
private theorem r081_6 : check priceData P081 703 23 16 12 .right .plain 9 6 = true := by decide +kernel
private theorem r081_7 : check priceData P081 703 23 16 12 .right .plain 9 7 = true := by decide +kernel
private theorem r081_8 : check priceData P081 703 23 16 12 .right .plain 9 8 = true := by decide +kernel

theorem checkedRight081 : checked priceData P081 703 23 16 12 .right .plain 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    r081_0,r081_1,r081_2,r081_3,r081_4,r081_5,r081_6,r081_7,r081_8,Bool.and_self]

end Spencer.Empirical.A269673
