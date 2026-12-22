import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test91 : Covers (claim second.vals rm0 .regular .middle) (((secondRect.cutX false).cutX false).cutZ false) := by
  exact checked (.x (.z (.leaf 1) (.x (.z (.leaf 1) (.leaf 1)) (.z (.leaf 1) (.leaf 1)))) (.z (.leaf 1) (.x (.z (.leaf 1) (.leaf 1)) (.z (.leaf 1) (.leaf 1))))) (by decide +kernel)
end Spencer.Offset.P19
