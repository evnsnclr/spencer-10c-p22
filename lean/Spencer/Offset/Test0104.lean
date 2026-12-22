import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test104 : Covers (claim second.vals rm0 .regular .middle) ((((((((secondRect.cutX true).cutX true).cutZ true).cutX true).cutZ false).cutX false).cutZ true).cutX false) := by
  exact checked (.z (.leaf 6) (.x (.z (.x (.leaf 1) (.z (.leaf 5) (.leaf 1))) (.leaf 1)) (.z (.x (.z (.leaf 5) (.leaf 4)) (.z (.leaf 5) (.leaf 4))) (.leaf 4)))) (by decide +kernel)
end Spencer.Offset.P19
