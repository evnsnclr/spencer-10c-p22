import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel033

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l266_0 : check priceData P266 671 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l266_1 : check priceData P266 671 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l266_2 : check priceData P266 671 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft266 : checked priceData P266 671 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l266_0,l266_1,l266_2,Bool.and_self]

private theorem r266_0 : check priceData P266 671 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r266_1 : check priceData P266 671 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r266_2 : check priceData P266 671 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight266 : checked priceData P266 671 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r266_0,r266_1,r266_2,Bool.and_self]

end Spencer.Empirical.A269673
