import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test690 : Covers (claim right rm5 .regular .middle) ((((((((rightRect.cutX false).cutX true).cutZ false).cutX true).cutZ false).cutX false).cutZ true).cutX false) := by
  exact checked (.z (.x (.leaf 3) (.z (.leaf 3) (.leaf 5))) (.x (.z (.leaf 5) (.leaf 4)) (.z (.leaf 5) (.leaf 4)))) (by decide +kernel)
end Spencer.Offset.P19
