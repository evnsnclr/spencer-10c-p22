import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test241 : Covers (claim right rm2 .regular .middle) (((((((rightRect.cutX true).cutX false).cutZ true).cutX false).cutZ true).cutX false).cutZ true) := by
  exact checked (.x (.z (.leaf 4) (.x (.z (.leaf 5) (.leaf 3)) (.z (.leaf 5) (.leaf 3)))) (.z (.leaf 4) (.x (.z (.leaf 5) (.leaf 3)) (.z (.leaf 5) (.leaf 3))))) (by decide +kernel)
end Spencer.Offset.P19
