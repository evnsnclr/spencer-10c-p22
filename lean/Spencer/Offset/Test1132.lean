import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1132 : Covers (claim second.vals rm7 .regular .middle) ((((((((secondRect.cutX false).cutX true).cutZ false).cutX false).cutZ false).cutX true).cutZ false).cutX false) := by
  exact checked (.z (.leaf 4) (.x (.z (.x (.z (.leaf 4) (.leaf 5)) (.z (.leaf 4) (.leaf 5))) (.x (.leaf 3) (.z (.leaf 5) (.leaf 3)))) (.z (.leaf 4) (.leaf 5)))) (by decide +kernel)
end Spencer.Offset.P19
