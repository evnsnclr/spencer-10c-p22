import Spencer.Offset.P19Rows
import Spencer.Offset.Rates19
import Spencer.Closing.Cover
namespace Spencer.Offset.P19
open Spencer.Closing Signs Check
set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option Elab.async false
theorem test776 : Covers (claim second.vals rm5 .regular .middle) ((((((((((((((secondRect.cutX false).cutX false).cutZ false).cutX false).cutZ false).cutX true).cutZ true).cutX true).cutZ true).cutX false).cutZ true).cutX true).cutZ false).cutX false) := by
  exact checked (.z (.leaf 0) (.x (.leaf 0) (.z (.leaf 0) (.x (.leaf 0) (.z (.leaf 0) (.x (.leaf 0) (.leaf 2))))))) (by decide +kernel)
end Spencer.Offset.P19
