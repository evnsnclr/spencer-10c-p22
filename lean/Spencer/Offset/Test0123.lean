import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test123 : Covers (claim third.vals rm0 .regular .middle) ((((((((thirdRect.cutX false).cutX false).cutZ false).cutX true).cutZ false).cutX true).cutZ true).cutX true) := by
  exact checked (.z (.x (.leaf 4) (.z (.leaf 4) (.x (.z (.leaf 4) (.leaf 5)) (.z (.leaf 4) (.leaf 5))))) (.x (.z (.leaf 5) (.leaf 3)) (.z (.leaf 5) (.leaf 3)))) (by decide +kernel)
end Spencer.Offset.P19
