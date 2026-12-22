import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1101 : Covers (claim first.vals rm7 .regular .middle) (((((firstRect.cutX true).cutX true).cutZ true).cutX true).cutZ true) := by
  exact checked (.x (.leaf 1) (.z (.x (.leaf 1) (.z (.leaf 3) (.leaf 1))) (.leaf 1))) (by decide +kernel)
end Spencer.Offset.P19
