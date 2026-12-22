import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel003

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l025_0 : check priceData P025 735 23 15 12 .left .left 6 0 = true := by decide +kernel
private theorem l025_1 : check priceData P025 735 23 15 12 .left .left 6 1 = true := by decide +kernel
private theorem l025_2 : check priceData P025 735 23 15 12 .left .left 6 2 = true := by decide +kernel
private theorem l025_3 : check priceData P025 735 23 15 12 .left .left 6 3 = true := by decide +kernel
private theorem l025_4 : check priceData P025 735 23 15 12 .left .left 6 4 = true := by decide +kernel
private theorem l025_5 : check priceData P025 735 23 15 12 .left .left 6 5 = true := by decide +kernel

theorem checkedLeft025 : checked priceData P025 735 23 15 12 .left .left 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    l025_0,l025_1,l025_2,l025_3,l025_4,l025_5,Bool.and_self]

private theorem r025_0 : check priceData P025 735 23 15 12 .right .plain 6 0 = true := by decide +kernel
private theorem r025_1 : check priceData P025 735 23 15 12 .right .plain 6 1 = true := by decide +kernel
private theorem r025_2 : check priceData P025 735 23 15 12 .right .plain 6 2 = true := by decide +kernel
private theorem r025_3 : check priceData P025 735 23 15 12 .right .plain 6 3 = true := by decide +kernel
private theorem r025_4 : check priceData P025 735 23 15 12 .right .plain 6 4 = true := by decide +kernel
private theorem r025_5 : check priceData P025 735 23 15 12 .right .plain 6 5 = true := by decide +kernel

theorem checkedRight025 : checked priceData P025 735 23 15 12 .right .plain 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    r025_0,r025_1,r025_2,r025_3,r025_4,r025_5,Bool.and_self]

end Spencer.Empirical.A269673
