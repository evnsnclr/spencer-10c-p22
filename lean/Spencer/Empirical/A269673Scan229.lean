import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel028

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l229_0 : check priceData P229 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l229_1 : check priceData P229 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l229_2 : check priceData P229 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l229_3 : check priceData P229 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l229_4 : check priceData P229 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft229 : checked priceData P229 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l229_0,l229_1,l229_2,l229_3,l229_4,Bool.and_self]

private theorem r229_0 : check priceData P229 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r229_1 : check priceData P229 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r229_2 : check priceData P229 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r229_3 : check priceData P229 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r229_4 : check priceData P229 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight229 : checked priceData P229 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r229_0,r229_1,r229_2,r229_3,r229_4,Bool.and_self]

end Spencer.Empirical.A269673
