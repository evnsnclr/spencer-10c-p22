import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1276 : Covers (claim third.vals rm8 .regular .middle) thirdRect := by
  exact checked (.leaf 3) (by decide +kernel)
end Spencer.Offset.P19
