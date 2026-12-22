import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel036

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l292_0 : check priceData P292 703 23 15 12 .left .left 3 0 = true := by decide +kernel
private theorem l292_1 : check priceData P292 703 23 15 12 .left .left 3 1 = true := by decide +kernel
private theorem l292_2 : check priceData P292 703 23 15 12 .left .left 3 2 = true := by decide +kernel

theorem checkedLeft292 : checked priceData P292 703 23 15 12 .left .left 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    l292_0,l292_1,l292_2,Bool.and_self]

private theorem r292_0 : check priceData P292 703 23 15 12 .right .plain 3 0 = true := by decide +kernel
private theorem r292_1 : check priceData P292 703 23 15 12 .right .plain 3 1 = true := by decide +kernel
private theorem r292_2 : check priceData P292 703 23 15 12 .right .plain 3 2 = true := by decide +kernel

theorem checkedRight292 : checked priceData P292 703 23 15 12 .right .plain 3 = true := by
  simp only [checked,show List.range 3 = [0, 1, 2] by decide,List.all_cons,List.all_nil,
    r292_0,r292_1,r292_2,Bool.and_self]

end Spencer.Empirical.A269673
