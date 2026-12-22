import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel024

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l198_0 : check priceData P198 671 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l198_1 : check priceData P198 671 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l198_2 : check priceData P198 671 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l198_3 : check priceData P198 671 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l198_4 : check priceData P198 671 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l198_5 : check priceData P198 671 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l198_6 : check priceData P198 671 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft198 : checked priceData P198 671 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l198_0,l198_1,l198_2,l198_3,l198_4,l198_5,l198_6,Bool.and_self]

private theorem r198_0 : check priceData P198 671 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r198_1 : check priceData P198 671 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r198_2 : check priceData P198 671 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r198_3 : check priceData P198 671 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r198_4 : check priceData P198 671 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r198_5 : check priceData P198 671 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r198_6 : check priceData P198 671 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight198 : checked priceData P198 671 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r198_0,r198_1,r198_2,r198_3,r198_4,r198_5,r198_6,Bool.and_self]

end Spencer.Empirical.A269673
