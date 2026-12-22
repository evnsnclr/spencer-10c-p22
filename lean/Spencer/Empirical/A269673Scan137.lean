import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel017

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l137_0 : check priceData P137 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l137_1 : check priceData P137 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l137_2 : check priceData P137 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l137_3 : check priceData P137 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l137_4 : check priceData P137 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft137 : checked priceData P137 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l137_0,l137_1,l137_2,l137_3,l137_4,Bool.and_self]

private theorem r137_0 : check priceData P137 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r137_1 : check priceData P137 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r137_2 : check priceData P137 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r137_3 : check priceData P137 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r137_4 : check priceData P137 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight137 : checked priceData P137 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r137_0,r137_1,r137_2,r137_3,r137_4,Bool.and_self]

end Spencer.Empirical.A269673
