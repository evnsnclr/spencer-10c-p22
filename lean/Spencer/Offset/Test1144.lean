import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1144 : Covers (claim second.vals rm7 .regular .middle) ((((((((secondRect.cutX false).cutX true).cutZ true).cutX false).cutZ false).cutX false).cutZ false).cutX true) := by
  exact checked (.z (.leaf 3) (.x (.z (.x (.z (.leaf 3) (.leaf 5)) (.z (.leaf 3) (.leaf 5))) (.leaf 5)) (.z (.x (.z (.leaf 3) (.leaf 5)) (.leaf 5)) (.leaf 5)))) (by decide +kernel)
end Spencer.Offset.P19
