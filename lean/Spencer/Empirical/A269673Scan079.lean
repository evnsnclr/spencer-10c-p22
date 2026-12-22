import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel009

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l079_0 : check priceData P079 607 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l079_1 : check priceData P079 607 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l079_2 : check priceData P079 607 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l079_3 : check priceData P079 607 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l079_4 : check priceData P079 607 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft079 : checked priceData P079 607 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l079_0,l079_1,l079_2,l079_3,l079_4,Bool.and_self]

private theorem r079_0 : check priceData P079 607 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r079_1 : check priceData P079 607 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r079_2 : check priceData P079 607 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r079_3 : check priceData P079 607 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r079_4 : check priceData P079 607 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight079 : checked priceData P079 607 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r079_0,r079_1,r079_2,r079_3,r079_4,Bool.and_self]

end Spencer.Empirical.A269673
