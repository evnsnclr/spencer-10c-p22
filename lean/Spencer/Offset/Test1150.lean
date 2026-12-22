import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1150 : Covers (claim second.vals rm7 .regular .middle) (((((((secondRect.cutX false).cutX true).cutZ true).cutX true).cutZ false).cutX true).cutZ true) := by
  exact checked (.x (.z (.x (.leaf 4) (.z (.leaf 5) (.leaf 4))) (.leaf 4)) (.z (.x (.z (.leaf 5) (.leaf 4)) (.z (.leaf 5) (.leaf 4))) (.leaf 4))) (by decide +kernel)
end Spencer.Offset.P19
