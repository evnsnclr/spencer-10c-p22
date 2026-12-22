import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test300 : Covers (claim second.vals rm2 .regular .middle) (((((((((secondRect.cutX true).cutX false).cutZ false).cutX true).cutZ true).cutX false).cutZ true).cutX false).cutZ false) := by
  exact checked (.x (.z (.x (.leaf 6) (.z (.leaf 5) (.leaf 6))) (.leaf 6)) (.z (.x (.z (.leaf 5) (.leaf 6)) (.z (.leaf 5) (.x (.leaf 6) (.leaf 5)))) (.leaf 6))) (by decide +kernel)
end Spencer.Offset.P19
