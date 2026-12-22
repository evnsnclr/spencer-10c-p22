import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel010

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l082_0 : check priceData P082 671 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l082_1 : check priceData P082 671 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l082_2 : check priceData P082 671 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l082_3 : check priceData P082 671 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l082_4 : check priceData P082 671 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l082_5 : check priceData P082 671 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l082_6 : check priceData P082 671 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft082 : checked priceData P082 671 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l082_0,l082_1,l082_2,l082_3,l082_4,l082_5,l082_6,Bool.and_self]

private theorem r082_0 : check priceData P082 671 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r082_1 : check priceData P082 671 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r082_2 : check priceData P082 671 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r082_3 : check priceData P082 671 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r082_4 : check priceData P082 671 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r082_5 : check priceData P082 671 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r082_6 : check priceData P082 671 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight082 : checked priceData P082 671 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r082_0,r082_1,r082_2,r082_3,r082_4,r082_5,r082_6,Bool.and_self]

end Spencer.Empirical.A269673
