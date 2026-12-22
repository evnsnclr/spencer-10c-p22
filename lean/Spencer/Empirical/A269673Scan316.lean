import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel039

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l316_0 : check priceData P316 767 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l316_1 : check priceData P316 767 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l316_2 : check priceData P316 767 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l316_3 : check priceData P316 767 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft316 : checked priceData P316 767 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l316_0,l316_1,l316_2,l316_3,Bool.and_self]

private theorem r316_0 : check priceData P316 767 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r316_1 : check priceData P316 767 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r316_2 : check priceData P316 767 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r316_3 : check priceData P316 767 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight316 : checked priceData P316 767 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r316_0,r316_1,r316_2,r316_3,Bool.and_self]

end Spencer.Empirical.A269673
