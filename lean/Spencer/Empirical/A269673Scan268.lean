import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel033

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l268_0 : check priceData P268 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l268_1 : check priceData P268 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l268_2 : check priceData P268 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft268 : checked priceData P268 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l268_0,l268_1,l268_2,Bool.and_self]

private theorem r268_0 : check priceData P268 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r268_1 : check priceData P268 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r268_2 : check priceData P268 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight268 : checked priceData P268 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r268_0,r268_1,r268_2,Bool.and_self]

end Spencer.Empirical.A269673
