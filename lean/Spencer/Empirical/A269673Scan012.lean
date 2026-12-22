import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel001

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l012_0 : check priceData P012 735 23 15 12 .left .left 6 0 = true := by decide +kernel
private theorem l012_1 : check priceData P012 735 23 15 12 .left .left 6 1 = true := by decide +kernel
private theorem l012_2 : check priceData P012 735 23 15 12 .left .left 6 2 = true := by decide +kernel
private theorem l012_3 : check priceData P012 735 23 15 12 .left .left 6 3 = true := by decide +kernel
private theorem l012_4 : check priceData P012 735 23 15 12 .left .left 6 4 = true := by decide +kernel
private theorem l012_5 : check priceData P012 735 23 15 12 .left .left 6 5 = true := by decide +kernel

theorem checkedLeft012 : checked priceData P012 735 23 15 12 .left .left 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    l012_0,l012_1,l012_2,l012_3,l012_4,l012_5,Bool.and_self]

private theorem r012_0 : check priceData P012 735 23 15 12 .right .plain 6 0 = true := by decide +kernel
private theorem r012_1 : check priceData P012 735 23 15 12 .right .plain 6 1 = true := by decide +kernel
private theorem r012_2 : check priceData P012 735 23 15 12 .right .plain 6 2 = true := by decide +kernel
private theorem r012_3 : check priceData P012 735 23 15 12 .right .plain 6 3 = true := by decide +kernel
private theorem r012_4 : check priceData P012 735 23 15 12 .right .plain 6 4 = true := by decide +kernel
private theorem r012_5 : check priceData P012 735 23 15 12 .right .plain 6 5 = true := by decide +kernel

theorem checkedRight012 : checked priceData P012 735 23 15 12 .right .plain 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    r012_0,r012_1,r012_2,r012_3,r012_4,r012_5,Bool.and_self]

end Spencer.Empirical.A269673
