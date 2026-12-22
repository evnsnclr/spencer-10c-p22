import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel024

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l194_0 : check priceData P194 639 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l194_1 : check priceData P194 639 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l194_2 : check priceData P194 639 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l194_3 : check priceData P194 639 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l194_4 : check priceData P194 639 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft194 : checked priceData P194 639 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l194_0,l194_1,l194_2,l194_3,l194_4,Bool.and_self]

private theorem r194_0 : check priceData P194 639 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r194_1 : check priceData P194 639 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r194_2 : check priceData P194 639 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r194_3 : check priceData P194 639 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r194_4 : check priceData P194 639 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight194 : checked priceData P194 639 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r194_0,r194_1,r194_2,r194_3,r194_4,Bool.and_self]

end Spencer.Empirical.A269673
