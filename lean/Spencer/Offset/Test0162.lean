import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test162 : Covers (claim third.vals rm0 .regular .middle) (((((((thirdRect.cutX true).cutX false).cutZ false).cutX true).cutZ false).cutX false).cutZ true) := by
  exact checked (.x (.z (.x (.leaf 5) (.z (.leaf 4) (.leaf 5))) (.leaf 3)) (.z (.x (.z (.leaf 4) (.leaf 5)) (.z (.leaf 4) (.leaf 5))) (.x (.leaf 3) (.leaf 5)))) (by decide +kernel)
end Spencer.Offset.P19
