import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test132 : Covers (claim third.vals rm0 .regular .middle) ((((((thirdRect.cutX false).cutX false).cutZ true).cutX true).cutZ false).cutX false) := by
  exact checked (.z (.leaf 3) (.x (.z (.x (.z (.leaf 3) (.leaf 5)) (.z (.leaf 3) (.leaf 5))) (.leaf 4)) (.z (.x (.z (.leaf 3) (.leaf 5)) (.leaf 5)) (.leaf 4)))) (by decide +kernel)
end Spencer.Offset.P19
