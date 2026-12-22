import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel020

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l164_0 : check priceData P164 639 23 14 12 .left .left 5 0 = true := by decide +kernel
private theorem l164_1 : check priceData P164 639 23 14 12 .left .left 5 1 = true := by decide +kernel
private theorem l164_2 : check priceData P164 639 23 14 12 .left .left 5 2 = true := by decide +kernel
private theorem l164_3 : check priceData P164 639 23 14 12 .left .left 5 3 = true := by decide +kernel
private theorem l164_4 : check priceData P164 639 23 14 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft164 : checked priceData P164 639 23 14 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l164_0,l164_1,l164_2,l164_3,l164_4,Bool.and_self]

private theorem r164_0 : check priceData P164 639 23 14 12 .right .plain 5 0 = true := by decide +kernel
private theorem r164_1 : check priceData P164 639 23 14 12 .right .plain 5 1 = true := by decide +kernel
private theorem r164_2 : check priceData P164 639 23 14 12 .right .plain 5 2 = true := by decide +kernel
private theorem r164_3 : check priceData P164 639 23 14 12 .right .plain 5 3 = true := by decide +kernel
private theorem r164_4 : check priceData P164 639 23 14 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight164 : checked priceData P164 639 23 14 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r164_0,r164_1,r164_2,r164_3,r164_4,Bool.and_self]

end Spencer.Empirical.A269673
