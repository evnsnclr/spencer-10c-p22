import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test1059 : Covers (claim right rm7 .regular .middle) (((((rightRect.cutX true).cutX false).cutZ false).cutX false).cutZ true) := by
  exact checked (.x (.leaf 3) (.z (.leaf 3) (.x (.leaf 5) (.z (.leaf 3) (.leaf 5))))) (by decide +kernel)
end Spencer.Offset.P19
