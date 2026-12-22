import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test893 : Covers (claim right rm6 .regular .middle) ((((((((rightRect.cutX false).cutX false).cutZ false).cutX false).cutZ true).cutX false).cutZ true).cutX false) := by
  exact checked (.z (.x (.z (.x (.z (.leaf 3) (.leaf 3)) (.leaf 3)) (.leaf 3)) (.leaf 3)) (.x (.z (.leaf 3) (.leaf 5)) (.z (.leaf 3) (.leaf 5)))) (by decide +kernel)
end Spencer.Offset.P19
