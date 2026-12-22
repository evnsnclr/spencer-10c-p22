import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test62 : Covers (claim first.vals rm0 .regular .middle) (((((((((firstRect.cutX false).cutX true).cutZ true).cutX false).cutZ false).cutX false).cutZ false).cutX false).cutZ true) := by
  exact checked (.x (.z (.leaf 1) (.leaf 1)) (.z (.x (.z (.leaf 1) (.leaf 1)) (.leaf 1)) (.leaf 1))) (by decide +kernel)
end Spencer.Offset.P19
