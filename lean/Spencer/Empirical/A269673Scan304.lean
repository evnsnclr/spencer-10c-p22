import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel038

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l304_0 : check priceData P304 703 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l304_1 : check priceData P304 703 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l304_2 : check priceData P304 703 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l304_3 : check priceData P304 703 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft304 : checked priceData P304 703 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l304_0,l304_1,l304_2,l304_3,Bool.and_self]

private theorem r304_0 : check priceData P304 703 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r304_1 : check priceData P304 703 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r304_2 : check priceData P304 703 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r304_3 : check priceData P304 703 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight304 : checked priceData P304 703 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r304_0,r304_1,r304_2,r304_3,Bool.and_self]

end Spencer.Empirical.A269673
