import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel022

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l182_0 : check priceData P182 671 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l182_1 : check priceData P182 671 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l182_2 : check priceData P182 671 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l182_3 : check priceData P182 671 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l182_4 : check priceData P182 671 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft182 : checked priceData P182 671 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l182_0,l182_1,l182_2,l182_3,l182_4,Bool.and_self]

private theorem r182_0 : check priceData P182 671 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r182_1 : check priceData P182 671 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r182_2 : check priceData P182 671 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r182_3 : check priceData P182 671 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r182_4 : check priceData P182 671 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight182 : checked priceData P182 671 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r182_0,r182_1,r182_2,r182_3,r182_4,Bool.and_self]

end Spencer.Empirical.A269673
