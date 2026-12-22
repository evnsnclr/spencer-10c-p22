import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel014

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l118_0 : check priceData P118 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l118_1 : check priceData P118 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l118_2 : check priceData P118 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l118_3 : check priceData P118 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l118_4 : check priceData P118 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft118 : checked priceData P118 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l118_0,l118_1,l118_2,l118_3,l118_4,Bool.and_self]

private theorem r118_0 : check priceData P118 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r118_1 : check priceData P118 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r118_2 : check priceData P118 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r118_3 : check priceData P118 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r118_4 : check priceData P118 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight118 : checked priceData P118 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r118_0,r118_1,r118_2,r118_3,r118_4,Bool.and_self]

end Spencer.Empirical.A269673
