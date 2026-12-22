import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel005

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l040_0 : check priceData P040 767 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l040_1 : check priceData P040 767 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l040_2 : check priceData P040 767 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l040_3 : check priceData P040 767 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l040_4 : check priceData P040 767 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft040 : checked priceData P040 767 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l040_0,l040_1,l040_2,l040_3,l040_4,Bool.and_self]

private theorem r040_0 : check priceData P040 767 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r040_1 : check priceData P040 767 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r040_2 : check priceData P040 767 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r040_3 : check priceData P040 767 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r040_4 : check priceData P040 767 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight040 : checked priceData P040 767 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r040_0,r040_1,r040_2,r040_3,r040_4,Bool.and_self]

end Spencer.Empirical.A269673
