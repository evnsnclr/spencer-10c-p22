import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel040

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l322_0 : check priceData P322 703 23 15 12 .left .left 4 0 = true := by decide +kernel
private theorem l322_1 : check priceData P322 703 23 15 12 .left .left 4 1 = true := by decide +kernel
private theorem l322_2 : check priceData P322 703 23 15 12 .left .left 4 2 = true := by decide +kernel
private theorem l322_3 : check priceData P322 703 23 15 12 .left .left 4 3 = true := by decide +kernel

theorem checkedLeft322 : checked priceData P322 703 23 15 12 .left .left 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    l322_0,l322_1,l322_2,l322_3,Bool.and_self]

private theorem r322_0 : check priceData P322 703 23 15 12 .right .plain 4 0 = true := by decide +kernel
private theorem r322_1 : check priceData P322 703 23 15 12 .right .plain 4 1 = true := by decide +kernel
private theorem r322_2 : check priceData P322 703 23 15 12 .right .plain 4 2 = true := by decide +kernel
private theorem r322_3 : check priceData P322 703 23 15 12 .right .plain 4 3 = true := by decide +kernel

theorem checkedRight322 : checked priceData P322 703 23 15 12 .right .plain 4 = true := by
  simp only [checked,show List.range 4 = [0, 1, 2, 3] by decide,List.all_cons,List.all_nil,
    r322_0,r322_1,r322_2,r322_3,Bool.and_self]

end Spencer.Empirical.A269673
