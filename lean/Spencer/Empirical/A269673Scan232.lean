import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel029

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l232_0 : check priceData P232 703 23 15 12 .left .left 5 0 = true := by decide +kernel
private theorem l232_1 : check priceData P232 703 23 15 12 .left .left 5 1 = true := by decide +kernel
private theorem l232_2 : check priceData P232 703 23 15 12 .left .left 5 2 = true := by decide +kernel
private theorem l232_3 : check priceData P232 703 23 15 12 .left .left 5 3 = true := by decide +kernel
private theorem l232_4 : check priceData P232 703 23 15 12 .left .left 5 4 = true := by decide +kernel

theorem checkedLeft232 : checked priceData P232 703 23 15 12 .left .left 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    l232_0,l232_1,l232_2,l232_3,l232_4,Bool.and_self]

private theorem r232_0 : check priceData P232 703 23 15 12 .right .plain 5 0 = true := by decide +kernel
private theorem r232_1 : check priceData P232 703 23 15 12 .right .plain 5 1 = true := by decide +kernel
private theorem r232_2 : check priceData P232 703 23 15 12 .right .plain 5 2 = true := by decide +kernel
private theorem r232_3 : check priceData P232 703 23 15 12 .right .plain 5 3 = true := by decide +kernel
private theorem r232_4 : check priceData P232 703 23 15 12 .right .plain 5 4 = true := by decide +kernel

theorem checkedRight232 : checked priceData P232 703 23 15 12 .right .plain 5 = true := by
  simp only [checked,show List.range 5 = [0, 1, 2, 3, 4] by decide,List.all_cons,List.all_nil,
    r232_0,r232_1,r232_2,r232_3,r232_4,Bool.and_self]

end Spencer.Empirical.A269673
