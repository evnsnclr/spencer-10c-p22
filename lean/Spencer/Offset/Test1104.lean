import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1104 : Covers (claim second.vals rm7 .regular .middle) ((((((secondRect.cutX false).cutX false).cutZ false).cutX false).cutZ false).cutX true) := by
  exact checked (.z (.x (.z (.leaf 1) (.x (.z (.leaf 1) (.leaf 3)) (.z (.leaf 1) (.leaf 3)))) (.z (.x (.leaf 1) (.z (.leaf 1) (.leaf 5))) (.leaf 3))) (.leaf 3)) (by decide +kernel)
end Spencer.Offset.P19
