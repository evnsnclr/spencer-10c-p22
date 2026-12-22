import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel038

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l311_0 : check priceData P311 799 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l311_1 : check priceData P311 799 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l311_2 : check priceData P311 799 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l311_3 : check priceData P311 799 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft311 : checked priceData P311 799 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l311_0,l311_1,l311_2,l311_3,Bool.and_self]

private theorem r311_0 : check priceData P311 799 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r311_1 : check priceData P311 799 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r311_2 : check priceData P311 799 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r311_3 : check priceData P311 799 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight311 : checked priceData P311 799 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r311_0,r311_1,r311_2,r311_3,Bool.and_self]

end Spencer.Empirical.A269673
