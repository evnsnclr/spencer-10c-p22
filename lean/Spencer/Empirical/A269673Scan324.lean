import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l324_0 : check priceData P324 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l324_1 : check priceData P324 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l324_2 : check priceData P324 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l324_3 : check priceData P324 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft324 : checked priceData P324 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l324_0,l324_1,l324_2,l324_3,Bool.and_self]

private theorem r324_0 : check priceData P324 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r324_1 : check priceData P324 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r324_2 : check priceData P324 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r324_3 : check priceData P324 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight324 : checked priceData P324 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r324_0,r324_1,r324_2,r324_3,Bool.and_self]

end Spencer.Empirical.A269673
