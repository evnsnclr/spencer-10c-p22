import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel032

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l256_0 : check priceData P256 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l256_1 : check priceData P256 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l256_2 : check priceData P256 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft256 : checked priceData P256 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l256_0,l256_1,l256_2,Bool.and_self]

private theorem r256_0 : check priceData P256 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r256_1 : check priceData P256 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r256_2 : check priceData P256 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight256 : checked priceData P256 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r256_0,r256_1,r256_2,Bool.and_self]

end Spencer.Empirical.A269673
