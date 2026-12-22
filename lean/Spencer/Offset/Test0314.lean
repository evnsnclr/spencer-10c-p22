import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test314 : Covers (claim second.vals rm2 .regular .middle) ((((((((secondRect.cutX true).cutX true).cutZ false).cutX false).cutZ true).cutX true).cutZ true).cutX false) := by
  exact checked (.z (.x (.z (.leaf 4) (.leaf 4)) (.z (.leaf 4) (.leaf 4))) (.x (.leaf 5) (.z (.x (.z (.leaf 4) (.leaf 5)) (.z (.leaf 4) (.leaf 5))) (.leaf 5)))) (by decide +kernel)
end Spencer.Offset.P19
