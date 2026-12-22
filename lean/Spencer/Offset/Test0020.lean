import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test20 : Covers (claim third.vals rlow .regular .low) ((thirdRect.cutX false).cutX true) := by
  exact checked (.z (.x (.z (.leaf 1) (.x (.z (.leaf 1) (.leaf 1)) (.leaf 1))) (.leaf 1)) (.leaf 1)) (by decide +kernel)
end Spencer.Offset.P19
