import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 36 -/

namespace Spencer.Empirical.A269673.Check

def last036 : Slice := ⟨802861,⟨-88079,486318,771902,2822111⟩,⟨-263963,73345,10,642776⟩,⟨-75531,74770,660703,640592⟩,⟨⟨301808,49293,78415,-791644⟩,⟨49293,945541,-44554,1062368⟩,⟨78415,-44554,961315,553098⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 6250, 6875, 7500]⟩⟩
def ranges036 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank036 : scan 2500 last036 ranges036 2343 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
