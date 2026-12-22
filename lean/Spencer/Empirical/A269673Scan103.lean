import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel012

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l103_0 : check priceData P103 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l103_1 : check priceData P103 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l103_2 : check priceData P103 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l103_3 : check priceData P103 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l103_4 : check priceData P103 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l103_5 : check priceData P103 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l103_6 : check priceData P103 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft103 : checked priceData P103 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l103_0,l103_1,l103_2,l103_3,l103_4,l103_5,l103_6,Bool.and_self]

private theorem r103_0 : check priceData P103 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r103_1 : check priceData P103 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r103_2 : check priceData P103 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r103_3 : check priceData P103 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r103_4 : check priceData P103 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r103_5 : check priceData P103 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r103_6 : check priceData P103 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight103 : checked priceData P103 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r103_0,r103_1,r103_2,r103_3,r103_4,r103_5,r103_6,Bool.and_self]

end Spencer.Empirical.A269673
