import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel008

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l071_0 : check priceData P071 703 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l071_1 : check priceData P071 703 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l071_2 : check priceData P071 703 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l071_3 : check priceData P071 703 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l071_4 : check priceData P071 703 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft071 : checked priceData P071 703 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l071_0,l071_1,l071_2,l071_3,l071_4,Bool.and_self]

private theorem r071_0 : check priceData P071 703 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r071_1 : check priceData P071 703 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r071_2 : check priceData P071 703 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r071_3 : check priceData P071 703 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r071_4 : check priceData P071 703 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight071 : checked priceData P071 703 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r071_0,r071_1,r071_2,r071_3,r071_4,Bool.and_self]

end Spencer.Empirical.A269673
