import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel032

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l258_0 : check priceData P258 575 23 14 12 .left .left 2 0 = true := by decide +kernel
private theorem l258_1 : check priceData P258 575 23 14 12 .left .left 2 1 = true := by decide +kernel

theorem checkedLeft258 : checked priceData P258 575 23 14 12 .left .left 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    l258_0,l258_1,Bool.and_self]

private theorem r258_0 : check priceData P258 575 23 14 12 .right .plain 2 0 = true := by decide +kernel
private theorem r258_1 : check priceData P258 575 23 14 12 .right .plain 2 1 = true := by decide +kernel

theorem checkedRight258 : checked priceData P258 575 23 14 12 .right .plain 2 = true := by
  simp only [checked,show List.range 2 = [0, 1] by decide,List.all_cons,List.all_nil,
    r258_0,r258_1,Bool.and_self]

end Spencer.Empirical.A269673
