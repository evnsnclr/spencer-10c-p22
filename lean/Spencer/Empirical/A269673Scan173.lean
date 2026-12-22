import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel021

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l173_0 : check priceData P173 607 23 14 12 .left .left 2 0 = true := by decide +kernel
private theorem l173_1 : check priceData P173 607 23 14 12 .left .left 2 1 = true := by decide +kernel

theorem checkedLeft173 : checked priceData P173 607 23 14 12 .left .left 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    l173_0,l173_1,Bool.and_self]

private theorem r173_0 : check priceData P173 607 23 14 12 .right .plain 2 0 = true := by decide +kernel
private theorem r173_1 : check priceData P173 607 23 14 12 .right .plain 2 1 = true := by decide +kernel

theorem checkedRight173 : checked priceData P173 607 23 14 12 .right .plain 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    r173_0,r173_1,Bool.and_self]

end Spencer.Empirical.A269673
