import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 100 -/

namespace Spencer.Empirical.A269673.Check

def last100 : Slice := ⟨503510,⟨-2,290570,0,830839⟩,⟨-180587,47433,39671,227689⟩,⟨-33286,9312,159776,4⟩,⟨⟨720713,113735,134788,-221270⟩,⟨113735,932698,-13763,381748⟩,⟨134788,-13763,846647,-435258⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 6250, 6875, 7500],[5000],[5000]⟩⟩
def ranges100 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank100 : scan 6406 last100 ranges100 6250 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
