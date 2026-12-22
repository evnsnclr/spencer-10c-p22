import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel022

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l176_0 : check priceData P176 607 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l176_1 : check priceData P176 607 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l176_2 : check priceData P176 607 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l176_3 : check priceData P176 607 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l176_4 : check priceData P176 607 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft176 : checked priceData P176 607 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l176_0,l176_1,l176_2,l176_3,l176_4,Bool.and_self]

private theorem r176_0 : check priceData P176 607 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r176_1 : check priceData P176 607 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r176_2 : check priceData P176 607 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r176_3 : check priceData P176 607 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r176_4 : check priceData P176 607 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight176 : checked priceData P176 607 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r176_0,r176_1,r176_2,r176_3,r176_4,Bool.and_self]

end Spencer.Empirical.A269673
