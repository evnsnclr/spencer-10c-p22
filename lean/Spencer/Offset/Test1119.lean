import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1119 : Covers (claim second.vals rm7 .regular .middle) (((((((secondRect.cutX false).cutX false).cutZ true).cutX false).cutZ true).cutX false).cutZ false) := by
  exact checked (.x (.z (.x (.z (.leaf 3) (.leaf 5)) (.leaf 5)) (.x (.leaf 1) (.z (.leaf 5) (.leaf 1)))) (.z (.x (.leaf 5) (.z (.leaf 5) (.leaf 4))) (.leaf 4))) (by decide +kernel)
end Spencer.Offset.P19
