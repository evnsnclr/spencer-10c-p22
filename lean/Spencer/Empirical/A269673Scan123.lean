import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel015

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l123_0 : check priceData P123 703 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l123_1 : check priceData P123 703 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l123_2 : check priceData P123 703 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l123_3 : check priceData P123 703 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l123_4 : check priceData P123 703 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft123 : checked priceData P123 703 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l123_0,l123_1,l123_2,l123_3,l123_4,Bool.and_self]

private theorem r123_0 : check priceData P123 703 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r123_1 : check priceData P123 703 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r123_2 : check priceData P123 703 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r123_3 : check priceData P123 703 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r123_4 : check priceData P123 703 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight123 : checked priceData P123 703 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r123_0,r123_1,r123_2,r123_3,r123_4,Bool.and_self]

end Spencer.Empirical.A269673
