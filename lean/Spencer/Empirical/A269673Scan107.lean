import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel013

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l107_0 : check priceData P107 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l107_1 : check priceData P107 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l107_2 : check priceData P107 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l107_3 : check priceData P107 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l107_4 : check priceData P107 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l107_5 : check priceData P107 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l107_6 : check priceData P107 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft107 : checked priceData P107 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l107_0,l107_1,l107_2,l107_3,l107_4,l107_5,l107_6,Bool.and_self]

private theorem r107_0 : check priceData P107 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r107_1 : check priceData P107 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r107_2 : check priceData P107 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r107_3 : check priceData P107 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r107_4 : check priceData P107 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r107_5 : check priceData P107 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r107_6 : check priceData P107 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight107 : checked priceData P107 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r107_0,r107_1,r107_2,r107_3,r107_4,r107_5,r107_6,Bool.and_self]

end Spencer.Empirical.A269673
