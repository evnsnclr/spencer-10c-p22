import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel038

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l308_0 : check priceData P308 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l308_1 : check priceData P308 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l308_2 : check priceData P308 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l308_3 : check priceData P308 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft308 : checked priceData P308 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l308_0,l308_1,l308_2,l308_3,Bool.and_self]

private theorem r308_0 : check priceData P308 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r308_1 : check priceData P308 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r308_2 : check priceData P308 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r308_3 : check priceData P308 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight308 : checked priceData P308 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r308_0,r308_1,r308_2,r308_3,Bool.and_self]

end Spencer.Empirical.A269673
