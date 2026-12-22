import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test954 : Covers (claim second.vals rm6 .regular .middle) (((((((((((secondRect.cutX false).cutX false).cutZ false).cutX false).cutZ true).cutX false).cutZ true).cutX false).cutZ false).cutX false).cutZ true) := by
  exact checked (.x (.z (.x (.leaf 0) (.leaf 2)) (.leaf 2)) (.z (.leaf 2) (.x (.leaf 2) (.z (.x (.leaf 2) (.leaf 1)) (.leaf 6))))) (by decide +kernel)
end Spencer.Offset.P19
