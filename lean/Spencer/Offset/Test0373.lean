import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test373 : Covers (claim second.vals rm3 .regular .middle) (((((((secondRect.cutX false).cutX false).cutZ false).cutX false).cutZ true).cutX false).cutZ true) := by
  exact checked (.x (.z (.x (.z (.leaf 1) (.leaf 2)) (.z (.x (.leaf 1) (.leaf 2)) (.leaf 2))) (.leaf 2)) (.z (.leaf 2) (.leaf 0))) (by decide +kernel)
end Spencer.Offset.P19
