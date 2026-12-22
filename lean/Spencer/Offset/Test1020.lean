import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1020 : Covers (claim third.vals rm6 .regular .middle) ((((((((thirdRect.cutX true).cutX true).cutZ false).cutX false).cutZ true).cutX true).cutZ true).cutX true) := by
  exact checked (.z (.x (.z (.x (.z (.leaf 3) (.leaf 3)) (.z (.leaf 3) (.leaf 3))) (.leaf 3)) (.z (.x (.z (.leaf 3) (.leaf 3)) (.leaf 3)) (.leaf 3))) (.leaf 3)) (by decide +kernel)
end Spencer.Offset.P19
