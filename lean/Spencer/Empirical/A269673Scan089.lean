import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel011

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l089_0 : check priceData P089 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l089_1 : check priceData P089 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l089_2 : check priceData P089 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft089 : checked priceData P089 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l089_0,l089_1,l089_2,Bool.and_self]

private theorem r089_0 : check priceData P089 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r089_1 : check priceData P089 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r089_2 : check priceData P089 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight089 : checked priceData P089 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r089_0,r089_1,r089_2,Bool.and_self]

end Spencer.Empirical.A269673
