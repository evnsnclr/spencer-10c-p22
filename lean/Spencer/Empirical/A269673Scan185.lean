import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel023

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l185_0 : check priceData P185 703 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l185_1 : check priceData P185 703 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l185_2 : check priceData P185 703 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l185_3 : check priceData P185 703 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l185_4 : check priceData P185 703 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft185 : checked priceData P185 703 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l185_0,l185_1,l185_2,l185_3,l185_4,Bool.and_self]

private theorem r185_0 : check priceData P185 703 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r185_1 : check priceData P185 703 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r185_2 : check priceData P185 703 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r185_3 : check priceData P185 703 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r185_4 : check priceData P185 703 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight185 : checked priceData P185 703 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r185_0,r185_1,r185_2,r185_3,r185_4,Bool.and_self]

end Spencer.Empirical.A269673
