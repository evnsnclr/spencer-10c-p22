import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel009

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l074_0 : check priceData P074 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l074_1 : check priceData P074 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l074_2 : check priceData P074 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft074 : checked priceData P074 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l074_0,l074_1,l074_2,Bool.and_self]

private theorem r074_0 : check priceData P074 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r074_1 : check priceData P074 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r074_2 : check priceData P074 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight074 : checked priceData P074 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r074_0,r074_1,r074_2,Bool.and_self]

end Spencer.Empirical.A269673
