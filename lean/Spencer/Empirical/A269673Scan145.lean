import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel018

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l145_0 : check priceData P145 639 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l145_1 : check priceData P145 639 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l145_2 : check priceData P145 639 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft145 : checked priceData P145 639 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l145_0,l145_1,l145_2,Bool.and_self]

private theorem r145_0 : check priceData P145 639 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r145_1 : check priceData P145 639 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r145_2 : check priceData P145 639 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight145 : checked priceData P145 639 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r145_0,r145_1,r145_2,Bool.and_self]

end Spencer.Empirical.A269673
