import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test268 : Covers (claim second.vals rm2 .regular .middle) ((((((secondRect.cutX false).cutX true).cutZ false).cutX false).cutZ true).cutX true) := by
  exact checked (.z (.x (.z (.leaf 1) (.leaf 2)) (.leaf 1)) (.x (.z (.leaf 2) (.leaf 0)) (.z (.x (.leaf 2) (.z (.leaf 1) (.leaf 2))) (.leaf 2)))) (by decide +kernel)
end Spencer.Offset.P19
