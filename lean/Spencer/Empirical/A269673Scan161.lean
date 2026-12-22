import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel020

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l161_0 : check priceData P161 703 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l161_1 : check priceData P161 703 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l161_2 : check priceData P161 703 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l161_3 : check priceData P161 703 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l161_4 : check priceData P161 703 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l161_5 : check priceData P161 703 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l161_6 : check priceData P161 703 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft161 : checked priceData P161 703 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l161_0,l161_1,l161_2,l161_3,l161_4,l161_5,l161_6,Bool.and_self]

private theorem r161_0 : check priceData P161 703 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r161_1 : check priceData P161 703 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r161_2 : check priceData P161 703 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r161_3 : check priceData P161 703 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r161_4 : check priceData P161 703 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r161_5 : check priceData P161 703 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r161_6 : check priceData P161 703 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight161 : checked priceData P161 703 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r161_0,r161_1,r161_2,r161_3,r161_4,r161_5,r161_6,Bool.and_self]

end Spencer.Empirical.A269673
