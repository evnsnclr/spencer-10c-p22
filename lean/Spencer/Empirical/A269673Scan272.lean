import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel034

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l272_0 : check priceData P272 735 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l272_1 : check priceData P272 735 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l272_2 : check priceData P272 735 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft272 : checked priceData P272 735 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l272_0,l272_1,l272_2,Bool.and_self]

private theorem r272_0 : check priceData P272 735 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r272_1 : check priceData P272 735 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r272_2 : check priceData P272 735 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight272 : checked priceData P272 735 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r272_0,r272_1,r272_2,Bool.and_self]

end Spencer.Empirical.A269673
