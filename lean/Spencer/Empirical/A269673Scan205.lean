import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel025

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l205_0 : check priceData P205 735 23 14 12 .left .left 5 0 = true := by decide +kernel
private theorem l205_1 : check priceData P205 735 23 14 12 .left .left 5 1 = true := by decide +kernel
private theorem l205_2 : check priceData P205 735 23 14 12 .left .left 5 2 = true := by decide +kernel
private theorem l205_3 : check priceData P205 735 23 14 12 .left .left 5 3 = true := by decide +kernel
private theorem l205_4 : check priceData P205 735 23 14 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft205 : checked priceData P205 735 23 14 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l205_0,l205_1,l205_2,l205_3,l205_4,Bool.and_self]

private theorem r205_0 : check priceData P205 735 23 14 12 .right .plain 5 0 = true := by decide +kernel
private theorem r205_1 : check priceData P205 735 23 14 12 .right .plain 5 1 = true := by decide +kernel
private theorem r205_2 : check priceData P205 735 23 14 12 .right .plain 5 2 = true := by decide +kernel
private theorem r205_3 : check priceData P205 735 23 14 12 .right .plain 5 3 = true := by decide +kernel
private theorem r205_4 : check priceData P205 735 23 14 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight205 : checked priceData P205 735 23 14 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r205_0,r205_1,r205_2,r205_3,r205_4,Bool.and_self]

end Spencer.Empirical.A269673
