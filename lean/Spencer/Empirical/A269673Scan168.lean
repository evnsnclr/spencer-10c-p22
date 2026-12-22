import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel021

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l168_0 : check priceData P168 639 23 14 12 .left .left 5 0 = true := by decide +kernel
private theorem l168_1 : check priceData P168 639 23 14 12 .left .left 5 1 = true := by decide +kernel
private theorem l168_2 : check priceData P168 639 23 14 12 .left .left 5 2 = true := by decide +kernel
private theorem l168_3 : check priceData P168 639 23 14 12 .left .left 5 3 = true := by decide +kernel
private theorem l168_4 : check priceData P168 639 23 14 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft168 : checked priceData P168 639 23 14 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l168_0,l168_1,l168_2,l168_3,l168_4,Bool.and_self]

private theorem r168_0 : check priceData P168 639 23 14 12 .right .plain 5 0 = true := by decide +kernel
private theorem r168_1 : check priceData P168 639 23 14 12 .right .plain 5 1 = true := by decide +kernel
private theorem r168_2 : check priceData P168 639 23 14 12 .right .plain 5 2 = true := by decide +kernel
private theorem r168_3 : check priceData P168 639 23 14 12 .right .plain 5 3 = true := by decide +kernel
private theorem r168_4 : check priceData P168 639 23 14 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight168 : checked priceData P168 639 23 14 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r168_0,r168_1,r168_2,r168_3,r168_4,Bool.and_self]

end Spencer.Empirical.A269673
