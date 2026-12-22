import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel038

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l307_0 : check priceData P307 735 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l307_1 : check priceData P307 735 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l307_2 : check priceData P307 735 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l307_3 : check priceData P307 735 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft307 : checked priceData P307 735 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l307_0,l307_1,l307_2,l307_3,Bool.and_self]

private theorem r307_0 : check priceData P307 735 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r307_1 : check priceData P307 735 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r307_2 : check priceData P307 735 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r307_3 : check priceData P307 735 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight307 : checked priceData P307 735 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r307_0,r307_1,r307_2,r307_3,Bool.and_self]

end Spencer.Empirical.A269673
