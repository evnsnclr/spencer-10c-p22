import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel006

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l049_0 : check priceData P049 607 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l049_1 : check priceData P049 607 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l049_2 : check priceData P049 607 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l049_3 : check priceData P049 607 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l049_4 : check priceData P049 607 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft049 : checked priceData P049 607 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l049_0,l049_1,l049_2,l049_3,l049_4,Bool.and_self]

private theorem r049_0 : check priceData P049 607 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r049_1 : check priceData P049 607 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r049_2 : check priceData P049 607 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r049_3 : check priceData P049 607 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r049_4 : check priceData P049 607 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight049 : checked priceData P049 607 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r049_0,r049_1,r049_2,r049_3,r049_4,Bool.and_self]

end Spencer.Empirical.A269673
