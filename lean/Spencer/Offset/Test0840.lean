import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test840 : Covers (claim third.vals rm5 .regular .middle) (((((((((((thirdRect.cutX true).cutX false).cutZ false).cutX false).cutZ true).cutX true).cutZ false).cutX false).cutZ false).cutX false).cutZ false) := by
  exact checked (.x (.z (.leaf 3) (.x (.z (.leaf 3) (.leaf 5)) (.z (.leaf 3) (.leaf 5)))) (.z (.leaf 3) (.x (.z (.leaf 3) (.leaf 5)) (.z (.leaf 3) (.leaf 5))))) (by decide +kernel)
end Spencer.Offset.P19
