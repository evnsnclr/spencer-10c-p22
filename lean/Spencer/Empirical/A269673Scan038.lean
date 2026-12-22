import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel004

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l038_0 : check priceData P038 735 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l038_1 : check priceData P038 735 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l038_2 : check priceData P038 735 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l038_3 : check priceData P038 735 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l038_4 : check priceData P038 735 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l038_5 : check priceData P038 735 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l038_6 : check priceData P038 735 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft038 : checked priceData P038 735 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l038_0,l038_1,l038_2,l038_3,l038_4,l038_5,l038_6,Bool.and_self]

private theorem r038_0 : check priceData P038 735 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r038_1 : check priceData P038 735 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r038_2 : check priceData P038 735 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r038_3 : check priceData P038 735 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r038_4 : check priceData P038 735 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r038_5 : check priceData P038 735 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r038_6 : check priceData P038 735 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight038 : checked priceData P038 735 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r038_0,r038_1,r038_2,r038_3,r038_4,r038_5,r038_6,Bool.and_self]

end Spencer.Empirical.A269673
