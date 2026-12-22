import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test208 : Covers (claim second.vals rm1 .regular .middle) ((((((secondRect.cutX true).cutX true).cutZ true).cutX false).cutZ false).cutX false) := by
  exact checked (.z (.x (.leaf 6) (.z (.leaf 6) (.leaf 3))) (.leaf 3)) (by decide +kernel)
end Spencer.Offset.P19
