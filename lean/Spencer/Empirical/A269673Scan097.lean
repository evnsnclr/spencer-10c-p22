import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel012

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l097_0 : check priceData P097 799 23 15 12 .left .left 7 0 = true := by decide +kernel
private theorem l097_1 : check priceData P097 799 23 15 12 .left .left 7 1 = true := by decide +kernel
private theorem l097_2 : check priceData P097 799 23 15 12 .left .left 7 2 = true := by decide +kernel
private theorem l097_3 : check priceData P097 799 23 15 12 .left .left 7 3 = true := by decide +kernel
private theorem l097_4 : check priceData P097 799 23 15 12 .left .left 7 4 = true := by decide +kernel
private theorem l097_5 : check priceData P097 799 23 15 12 .left .left 7 5 = true := by decide +kernel
private theorem l097_6 : check priceData P097 799 23 15 12 .left .left 7 6 = true := by decide +kernel

theorem checkedLeft097 : checked priceData P097 799 23 15 12 .left .left 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    l097_0,l097_1,l097_2,l097_3,l097_4,l097_5,l097_6,Bool.and_self]

private theorem r097_0 : check priceData P097 799 23 15 12 .right .plain 7 0 = true := by decide +kernel
private theorem r097_1 : check priceData P097 799 23 15 12 .right .plain 7 1 = true := by decide +kernel
private theorem r097_2 : check priceData P097 799 23 15 12 .right .plain 7 2 = true := by decide +kernel
private theorem r097_3 : check priceData P097 799 23 15 12 .right .plain 7 3 = true := by decide +kernel
private theorem r097_4 : check priceData P097 799 23 15 12 .right .plain 7 4 = true := by decide +kernel
private theorem r097_5 : check priceData P097 799 23 15 12 .right .plain 7 5 = true := by decide +kernel
private theorem r097_6 : check priceData P097 799 23 15 12 .right .plain 7 6 = true := by decide +kernel

theorem checkedRight097 : checked priceData P097 799 23 15 12 .right .plain 7 = true := by
  simp only [checked,show List.range 7 = [0, 1, 2, 3, 4, 5, 6] by decide,List.all_cons,List.all_nil,
    r097_0,r097_1,r097_2,r097_3,r097_4,r097_5,r097_6,Bool.and_self]

end Spencer.Empirical.A269673
