import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel004

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l035_0 : check priceData P035 767 23 16 12 .left .left 9 0 = true := by decide +kernel
private theorem l035_1 : check priceData P035 767 23 16 12 .left .left 9 1 = true := by decide +kernel
private theorem l035_2 : check priceData P035 767 23 16 12 .left .left 9 2 = true := by decide +kernel
private theorem l035_3 : check priceData P035 767 23 16 12 .left .left 9 3 = true := by decide +kernel
private theorem l035_4 : check priceData P035 767 23 16 12 .left .left 9 4 = true := by decide +kernel
private theorem l035_5 : check priceData P035 767 23 16 12 .left .left 9 5 = true := by decide +kernel
private theorem l035_6 : check priceData P035 767 23 16 12 .left .left 9 6 = true := by decide +kernel
private theorem l035_7 : check priceData P035 767 23 16 12 .left .left 9 7 = true := by decide +kernel
private theorem l035_8 : check priceData P035 767 23 16 12 .left .left 9 8 = true := by decide +kernel

theorem checkedLeft035 : checked priceData P035 767 23 16 12 .left .left 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    l035_0,l035_1,l035_2,l035_3,l035_4,l035_5,l035_6,l035_7,l035_8,Bool.and_self]

private theorem r035_0 : check priceData P035 767 23 16 12 .right .plain 9 0 = true := by decide +kernel
private theorem r035_1 : check priceData P035 767 23 16 12 .right .plain 9 1 = true := by decide +kernel
private theorem r035_2 : check priceData P035 767 23 16 12 .right .plain 9 2 = true := by decide +kernel
private theorem r035_3 : check priceData P035 767 23 16 12 .right .plain 9 3 = true := by decide +kernel
private theorem r035_4 : check priceData P035 767 23 16 12 .right .plain 9 4 = true := by decide +kernel
private theorem r035_5 : check priceData P035 767 23 16 12 .right .plain 9 5 = true := by decide +kernel
private theorem r035_6 : check priceData P035 767 23 16 12 .right .plain 9 6 = true := by decide +kernel
private theorem r035_7 : check priceData P035 767 23 16 12 .right .plain 9 7 = true := by decide +kernel
private theorem r035_8 : check priceData P035 767 23 16 12 .right .plain 9 8 = true := by decide +kernel

theorem checkedRight035 : checked priceData P035 767 23 16 12 .right .plain 9 = true := by
  simp only [checked,show List.range 9 = [0, 1, 2, 3, 4, 5, 6, 7, 8] by decide,List.all_cons,List.all_nil,
    r035_0,r035_1,r035_2,r035_3,r035_4,r035_5,r035_6,r035_7,r035_8,Bool.and_self]

end Spencer.Empirical.A269673
