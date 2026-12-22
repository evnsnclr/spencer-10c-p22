import Spencer.Empirical.CubicModel
import Spencer.Empirical.A269673PriceBase
import Spencer.Empirical.A269673Panel005

namespace Spencer.Empirical.A269673
open Cubic.Price

set_option maxHeartbeats 200000000
set_option maxRecDepth 32768

private theorem l044_0 : check priceData P044 735 23 15 12 .left .left 6 0 = true := by decide +kernel
private theorem l044_1 : check priceData P044 735 23 15 12 .left .left 6 1 = true := by decide +kernel
private theorem l044_2 : check priceData P044 735 23 15 12 .left .left 6 2 = true := by decide +kernel
private theorem l044_3 : check priceData P044 735 23 15 12 .left .left 6 3 = true := by decide +kernel
private theorem l044_4 : check priceData P044 735 23 15 12 .left .left 6 4 = true := by decide +kernel
private theorem l044_5 : check priceData P044 735 23 15 12 .left .left 6 5 = true := by decide +kernel

theorem checkedLeft044 : checked priceData P044 735 23 15 12 .left .left 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    l044_0,l044_1,l044_2,l044_3,l044_4,l044_5,Bool.and_self]

private theorem r044_0 : check priceData P044 735 23 15 12 .right .plain 6 0 = true := by decide +kernel
private theorem r044_1 : check priceData P044 735 23 15 12 .right .plain 6 1 = true := by decide +kernel
private theorem r044_2 : check priceData P044 735 23 15 12 .right .plain 6 2 = true := by decide +kernel
private theorem r044_3 : check priceData P044 735 23 15 12 .right .plain 6 3 = true := by decide +kernel
private theorem r044_4 : check priceData P044 735 23 15 12 .right .plain 6 4 = true := by decide +kernel
private theorem r044_5 : check priceData P044 735 23 15 12 .right .plain 6 5 = true := by decide +kernel

theorem checkedRight044 : checked priceData P044 735 23 15 12 .right .plain 6 = true := by
  simp only [checked,show List.range 6 = [0, 1, 2, 3, 4, 5] by decide,List.all_cons,List.all_nil,
    r044_0,r044_1,r044_2,r044_3,r044_4,r044_5,Bool.and_self]

end Spencer.Empirical.A269673
