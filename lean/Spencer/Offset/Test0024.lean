import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test24 : Covers (claim fixed.vals rhigh .fixed .high) unitRect := by
  exact checked (.leaf 0) (by decide +kernel)
end Spencer.Offset.P19
