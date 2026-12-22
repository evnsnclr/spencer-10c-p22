import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test279 : Covers (claim second.vals rm2 .regular .middle) ((((((((((((secondRect.cutX true).cutX false).cutZ false).cutX false).cutZ true).cutX false).cutZ false).cutX true).cutZ false).cutX false).cutZ true).cutX true) := by
  exact checked (.z (.x (.z (.leaf 5) (.leaf 6)) (.z (.x (.z (.leaf 4) (.leaf 5)) (.z (.leaf 4) (.leaf 5))) (.leaf 5))) (.leaf 6)) (by decide +kernel)
end Spencer.Offset.P19
