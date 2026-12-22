import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test401 : Covers (claim second.vals rm3 .regular .middle) ((((((((((secondRect.cutX true).cutX false).cutZ false).cutX false).cutZ false).cutX true).cutZ true).cutX false).cutZ true).cutX true) := by
  exact checked (.z (.leaf 4) (.x (.z (.leaf 4) (.leaf 4)) (.leaf 4))) (by decide +kernel)
end Spencer.Offset.P19
