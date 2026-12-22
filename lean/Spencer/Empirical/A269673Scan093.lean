import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel011

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l093_0 : check priceData P093 735 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l093_1 : check priceData P093 735 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l093_2 : check priceData P093 735 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l093_3 : check priceData P093 735 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l093_4 : check priceData P093 735 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l093_5 : check priceData P093 735 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l093_6 : check priceData P093 735 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft093 : checked priceData P093 735 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l093_0,l093_1,l093_2,l093_3,l093_4,l093_5,l093_6,Bool.and_self]

private theorem r093_0 : check priceData P093 735 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r093_1 : check priceData P093 735 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r093_2 : check priceData P093 735 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r093_3 : check priceData P093 735 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r093_4 : check priceData P093 735 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r093_5 : check priceData P093 735 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r093_6 : check priceData P093 735 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight093 : checked priceData P093 735 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r093_0,r093_1,r093_2,r093_3,r093_4,r093_5,r093_6,Bool.and_self]

end Spencer.Empirical.A269673
