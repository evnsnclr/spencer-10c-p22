import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test671 : Covers (claim tail rm5 .tail .middle) unitRect := by
  exact checked (.z (.z (.z (.leaf 2) (.leaf 1)) (.leaf 1)) (.z (.z (.leaf 1) (.z (.leaf 2) (.leaf 0))) (.leaf 0))) (by decide +kernel)
end Spencer.Offset.P19
