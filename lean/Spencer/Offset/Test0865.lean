import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test865 : Covers (claim third.vals rm5 .regular .middle) (((((((((((thirdRect.cutX true).cutX true).cutZ false).cutX false).cutZ true).cutX true).cutZ false).cutX false).cutZ true).cutX false).cutZ true) := by
  exact checked (.x (.z (.leaf 5) (.x (.z (.leaf 5) (.leaf 4)) (.z (.leaf 5) (.leaf 4)))) (.z (.leaf 5) (.x (.z (.leaf 5) (.leaf 4)) (.z (.leaf 5) (.leaf 4))))) (by decide +kernel)
end Spencer.Offset.P19
