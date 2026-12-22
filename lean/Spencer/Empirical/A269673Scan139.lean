import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel017

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l139_0 : check priceData P139 735 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l139_1 : check priceData P139 735 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l139_2 : check priceData P139 735 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l139_3 : check priceData P139 735 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l139_4 : check priceData P139 735 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft139 : checked priceData P139 735 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l139_0,l139_1,l139_2,l139_3,l139_4,Bool.and_self]

private theorem r139_0 : check priceData P139 735 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r139_1 : check priceData P139 735 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r139_2 : check priceData P139 735 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r139_3 : check priceData P139 735 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r139_4 : check priceData P139 735 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight139 : checked priceData P139 735 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r139_0,r139_1,r139_2,r139_3,r139_4,Bool.and_self]

end Spencer.Empirical.A269673
