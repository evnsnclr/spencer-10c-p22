import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test106 : Covers (claim second.vals rm0 .regular .middle) (((((((secondRect.cutX true).cutX true).cutZ true).cutX true).cutZ false).cutX true).cutZ false) := by
  exact checked (.x (.z (.x (.z (.leaf 6) (.leaf 6)) (.z (.leaf 6) (.leaf 6))) (.leaf 6)) (.z (.x (.z (.leaf 6) (.leaf 6)) (.z (.leaf 6) (.leaf 6))) (.leaf 6))) (by decide +kernel)
end Spencer.Offset.P19
