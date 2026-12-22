import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel020

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l160_0 : check priceData P160 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l160_1 : check priceData P160 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l160_2 : check priceData P160 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l160_3 : check priceData P160 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l160_4 : check priceData P160 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft160 : checked priceData P160 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l160_0,l160_1,l160_2,l160_3,l160_4,Bool.and_self]

private theorem r160_0 : check priceData P160 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r160_1 : check priceData P160 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r160_2 : check priceData P160 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r160_3 : check priceData P160 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r160_4 : check priceData P160 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight160 : checked priceData P160 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r160_0,r160_1,r160_2,r160_3,r160_4,Bool.and_self]

end Spencer.Empirical.A269673
