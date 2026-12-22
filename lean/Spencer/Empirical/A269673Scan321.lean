import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l321_0 : check priceData P321 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l321_1 : check priceData P321 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l321_2 : check priceData P321 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l321_3 : check priceData P321 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft321 : checked priceData P321 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l321_0,l321_1,l321_2,l321_3,Bool.and_self]

private theorem r321_0 : check priceData P321 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r321_1 : check priceData P321 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r321_2 : check priceData P321 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r321_3 : check priceData P321 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight321 : checked priceData P321 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r321_0,r321_1,r321_2,r321_3,Bool.and_self]

end Spencer.Empirical.A269673
