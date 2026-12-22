import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel017

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l136_0 : check priceData P136 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l136_1 : check priceData P136 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l136_2 : check priceData P136 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l136_3 : check priceData P136 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l136_4 : check priceData P136 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft136 : checked priceData P136 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l136_0,l136_1,l136_2,l136_3,l136_4,Bool.and_self]

private theorem r136_0 : check priceData P136 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r136_1 : check priceData P136 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r136_2 : check priceData P136 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r136_3 : check priceData P136 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r136_4 : check priceData P136 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight136 : checked priceData P136 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r136_0,r136_1,r136_2,r136_3,r136_4,Bool.and_self]

end Spencer.Empirical.A269673
