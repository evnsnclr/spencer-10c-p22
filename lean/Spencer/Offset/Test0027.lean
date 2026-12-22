import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test27 : Covers (claim first.vals rhigh .regular .high) (firstRect.cutX true) := by
  exact checked (.x (.leaf 0) (.z (.x (.z (.x (.leaf 0) (.leaf 1)) (.x (.leaf 0) (.leaf 1))) (.leaf 1)) (.x (.z (.x (.leaf 0) (.leaf 1)) (.leaf 1)) (.leaf 1)))) (by decide +kernel)
end Spencer.Offset.P19
