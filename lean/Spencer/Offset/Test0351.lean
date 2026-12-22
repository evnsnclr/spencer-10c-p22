import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test351 : Covers (claim first.vals rm3 .regular .middle) ((((firstRect.cutX false).cutX false).cutZ false).cutX true) := by
  exact checked (.z (.leaf 1) (.x (.z (.leaf 1) (.x (.leaf 2) (.z (.leaf 1) (.leaf 2)))) (.z (.leaf 1) (.x (.z (.leaf 1) (.leaf 2)) (.z (.leaf 1) (.leaf 2)))))) (by decide +kernel)
end Spencer.Offset.P19
