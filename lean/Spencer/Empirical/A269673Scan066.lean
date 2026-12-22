import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel008

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l066_0 : check priceData P066 767 23 16 12 .left .left 9 0 = true := by decide +kernel
private theorem l066_1 : check priceData P066 767 23 16 12 .left .left 9 1 = true := by decide +kernel
private theorem l066_2 : check priceData P066 767 23 16 12 .left .left 9 2 = true := by decide +kernel
private theorem l066_3 : check priceData P066 767 23 16 12 .left .left 9 3 = true := by decide +kernel
private theorem l066_4 : check priceData P066 767 23 16 12 .left .left 9 4 = true := by decide +kernel
private theorem l066_5 : check priceData P066 767 23 16 12 .left .left 9 5 = true := by decide +kernel
private theorem l066_6 : check priceData P066 767 23 16 12 .left .left 9 6 = true := by decide +kernel
private theorem l066_7 : check priceData P066 767 23 16 12 .left .left 9 7 = true := by decide +kernel
private theorem l066_8 : check priceData P066 767 23 16 12 .left .left 9 8 = true := by decide +kernel

theorem checkedLeft066 : checked priceData P066 767 23 16 12 .left .left 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    l066_0,l066_1,l066_2,l066_3,l066_4,l066_5,l066_6,l066_7,l066_8,Bool.and_self]

private theorem r066_0 : check priceData P066 767 23 16 12 .right .plain 9 0 = true := by decide +kernel
private theorem r066_1 : check priceData P066 767 23 16 12 .right .plain 9 1 = true := by decide +kernel
private theorem r066_2 : check priceData P066 767 23 16 12 .right .plain 9 2 = true := by decide +kernel
private theorem r066_3 : check priceData P066 767 23 16 12 .right .plain 9 3 = true := by decide +kernel
private theorem r066_4 : check priceData P066 767 23 16 12 .right .plain 9 4 = true := by decide +kernel
private theorem r066_5 : check priceData P066 767 23 16 12 .right .plain 9 5 = true := by decide +kernel
private theorem r066_6 : check priceData P066 767 23 16 12 .right .plain 9 6 = true := by decide +kernel
private theorem r066_7 : check priceData P066 767 23 16 12 .right .plain 9 7 = true := by decide +kernel
private theorem r066_8 : check priceData P066 767 23 16 12 .right .plain 9 8 = true := by decide +kernel

theorem checkedRight066 : checked priceData P066 767 23 16 12 .right .plain 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    r066_0,r066_1,r066_2,r066_3,r066_4,r066_5,r066_6,r066_7,r066_8,Bool.and_self]

end Spencer.Empirical.A269673
