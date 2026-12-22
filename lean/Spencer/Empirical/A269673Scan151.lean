import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel018

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l151_0 : check priceData P151 607 23 14 12 .left .left 2 0 = true := by decide +kernel
private theorem l151_1 : check priceData P151 607 23 14 12 .left .left 2 1 = true := by decide +kernel

theorem checkedLeft151 : checked priceData P151 607 23 14 12 .left .left 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    l151_0,l151_1,Bool.and_self]

private theorem r151_0 : check priceData P151 607 23 14 12 .right .plain 2 0 = true := by decide +kernel
private theorem r151_1 : check priceData P151 607 23 14 12 .right .plain 2 1 = true := by decide +kernel

theorem checkedRight151 : checked priceData P151 607 23 14 12 .right .plain 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    r151_0,r151_1,Bool.and_self]

end Spencer.Empirical.A269673
