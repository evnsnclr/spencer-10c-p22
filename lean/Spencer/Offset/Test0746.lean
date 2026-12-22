import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test746 : Covers (claim first.vals rm5 .regular .middle) ((((((((firstRect.cutX true).cutX true).cutZ false).cutX true).cutZ true).cutX false).cutZ true).cutX false) := by
  exact checked (.z (.leaf 0) (.x (.z (.x (.leaf 0) (.z (.leaf 0) (.leaf 2))) (.leaf 2)) (.z (.x (.z (.leaf 0) (.leaf 2)) (.z (.leaf 0) (.leaf 2))) (.leaf 2)))) (by decide +kernel)
end Spencer.Offset.P19
