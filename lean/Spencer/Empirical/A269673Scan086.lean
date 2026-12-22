import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel010

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l086_0 : check priceData P086 639 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l086_1 : check priceData P086 639 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l086_2 : check priceData P086 639 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l086_3 : check priceData P086 639 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l086_4 : check priceData P086 639 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft086 : checked priceData P086 639 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l086_0,l086_1,l086_2,l086_3,l086_4,Bool.and_self]

private theorem r086_0 : check priceData P086 639 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r086_1 : check priceData P086 639 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r086_2 : check priceData P086 639 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r086_3 : check priceData P086 639 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r086_4 : check priceData P086 639 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight086 : checked priceData P086 639 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r086_0,r086_1,r086_2,r086_3,r086_4,Bool.and_self]

end Spencer.Empirical.A269673
