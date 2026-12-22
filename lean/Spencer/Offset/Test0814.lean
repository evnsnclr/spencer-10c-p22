import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test814 : Covers (claim second.vals rm5 .regular .middle) (((((secondRect.cutX false).cutX false).cutZ true).cutX false).cutZ false) := by
  exact checked (.x (.z (.x (.leaf 2) (.z (.leaf 2) (.x (.z (.leaf 2) (.leaf 0)) (.leaf 0)))) (.leaf 0)) (.z (.x (.z (.leaf 2) (.leaf 0)) (.leaf 3)) (.leaf 0))) (by decide +kernel)
end Spencer.Offset.P19
