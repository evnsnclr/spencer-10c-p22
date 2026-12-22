import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel014

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l116_0 : check priceData P116 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l116_1 : check priceData P116 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l116_2 : check priceData P116 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l116_3 : check priceData P116 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l116_4 : check priceData P116 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft116 : checked priceData P116 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l116_0,l116_1,l116_2,l116_3,l116_4,Bool.and_self]

private theorem r116_0 : check priceData P116 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r116_1 : check priceData P116 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r116_2 : check priceData P116 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r116_3 : check priceData P116 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r116_4 : check priceData P116 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight116 : checked priceData P116 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r116_0,r116_1,r116_2,r116_3,r116_4,Bool.and_self]

end Spencer.Empirical.A269673
