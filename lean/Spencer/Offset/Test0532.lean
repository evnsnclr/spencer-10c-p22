import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test532 : Covers (claim right rm4 .regular .middle) ((((((((rightRect.cutX true).cutX false).cutZ false).cutX true).cutZ false).cutX true).cutZ false).cutX false) := by
  exact checked (.z (.x (.z (.x (.z (.leaf 3) (.leaf 5)) (.leaf 5)) (.leaf 4)) (.z (.leaf 5) (.leaf 4))) (.leaf 4)) (by decide +kernel)
end Spencer.Offset.P19
