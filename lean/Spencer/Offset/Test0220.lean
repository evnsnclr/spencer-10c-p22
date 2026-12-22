import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test220 : Covers (claim third.vals rm1 .regular .middle) thirdRect := by
  exact checked (.x (.x (.z (.leaf 4) (.x (.z (.x (.leaf 5) (.leaf 4)) (.leaf 5)) (.leaf 4))) (.leaf 4)) (.leaf 4)) (by decide +kernel)
end Spencer.Offset.P19
