import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel035

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l282_0 : check priceData P282 671 23 14 12 .left .left 2 0 = true := by decide +kernel
private theorem l282_1 : check priceData P282 671 23 14 12 .left .left 2 1 = true := by decide +kernel

theorem checkedLeft282 : checked priceData P282 671 23 14 12 .left .left 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    l282_0,l282_1,Bool.and_self]

private theorem r282_0 : check priceData P282 671 23 14 12 .right .plain 2 0 = true := by decide +kernel
private theorem r282_1 : check priceData P282 671 23 14 12 .right .plain 2 1 = true := by decide +kernel

theorem checkedRight282 : checked priceData P282 671 23 14 12 .right .plain 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    r282_0,r282_1,Bool.and_self]

end Spencer.Empirical.A269673
