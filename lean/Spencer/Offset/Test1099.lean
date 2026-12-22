import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1099 : Covers (claim first.vals rm7 .regular .middle) (((((((firstRect.cutX true).cutX true).cutZ true).cutX true).cutZ false).cutX false).cutZ true) := by
  exact checked (.x (.z (.leaf 2) (.x (.leaf 2) (.z (.leaf 2) (.leaf 1)))) (.z (.x (.z (.leaf 2) (.leaf 1)) (.leaf 1)) (.leaf 1))) (by decide +kernel)
end Spencer.Offset.P19
