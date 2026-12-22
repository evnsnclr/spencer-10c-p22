import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l326_0 : check priceData P326 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l326_1 : check priceData P326 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l326_2 : check priceData P326 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l326_3 : check priceData P326 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft326 : checked priceData P326 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l326_0,l326_1,l326_2,l326_3,Bool.and_self]

private theorem r326_0 : check priceData P326 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r326_1 : check priceData P326 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r326_2 : check priceData P326 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r326_3 : check priceData P326 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight326 : checked priceData P326 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r326_0,r326_1,r326_2,r326_3,Bool.and_self]

end Spencer.Empirical.A269673
