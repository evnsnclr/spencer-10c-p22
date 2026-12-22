import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel000

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l007_0 : check priceData P007 735 23 15 12 .left .left 6 0 = true := by decide +kernel
private theorem l007_1 : check priceData P007 735 23 15 12 .left .left 6 1 = true := by decide +kernel
private theorem l007_2 : check priceData P007 735 23 15 12 .left .left 6 2 = true := by decide +kernel
private theorem l007_3 : check priceData P007 735 23 15 12 .left .left 6 3 = true := by decide +kernel
private theorem l007_4 : check priceData P007 735 23 15 12 .left .left 6 4 = true := by decide +kernel
private theorem l007_5 : check priceData P007 735 23 15 12 .left .left 6 5 = true := by decide +kernel

theorem checkedLeft007 : checked priceData P007 735 23 15 12 .left .left 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    l007_0,l007_1,l007_2,l007_3,l007_4,l007_5,Bool.and_self]

private theorem r007_0 : check priceData P007 735 23 15 12 .right .plain 6 0 = true := by decide +kernel
private theorem r007_1 : check priceData P007 735 23 15 12 .right .plain 6 1 = true := by decide +kernel
private theorem r007_2 : check priceData P007 735 23 15 12 .right .plain 6 2 = true := by decide +kernel
private theorem r007_3 : check priceData P007 735 23 15 12 .right .plain 6 3 = true := by decide +kernel
private theorem r007_4 : check priceData P007 735 23 15 12 .right .plain 6 4 = true := by decide +kernel
private theorem r007_5 : check priceData P007 735 23 15 12 .right .plain 6 5 = true := by decide +kernel

theorem checkedRight007 : checked priceData P007 735 23 15 12 .right .plain 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    r007_0,r007_1,r007_2,r007_3,r007_4,r007_5,Bool.and_self]

end Spencer.Empirical.A269673
