import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel026

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l215_0 : check priceData P215 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l215_1 : check priceData P215 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l215_2 : check priceData P215 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l215_3 : check priceData P215 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l215_4 : check priceData P215 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l215_5 : check priceData P215 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l215_6 : check priceData P215 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft215 : checked priceData P215 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l215_0,l215_1,l215_2,l215_3,l215_4,l215_5,l215_6,Bool.and_self]

private theorem r215_0 : check priceData P215 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r215_1 : check priceData P215 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r215_2 : check priceData P215 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r215_3 : check priceData P215 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r215_4 : check priceData P215 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r215_5 : check priceData P215 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r215_6 : check priceData P215 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight215 : checked priceData P215 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r215_0,r215_1,r215_2,r215_3,r215_4,r215_5,r215_6,Bool.and_self]

end Spencer.Empirical.A269673
