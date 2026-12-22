import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test8 : Covers (claim second.vals rlow .regular .low) (secondRect.cutX false) := by
  exact checked (.x (.z (.x (.z (.leaf 0) (.leaf 0)) (.z (.leaf 0) (.leaf 0))) (.leaf 0)) (.z (.x (.z (.leaf 0) (.leaf 0)) (.leaf 0)) (.leaf 0))) (by decide +kernel)
end Spencer.Offset.P19
