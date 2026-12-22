import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 68 -/

namespace Spencer.Empirical.A269673.Check

def last068 : Slice := ⟨883332,⟨-29012,419124,195382,1428221⟩,⟨-253367,77509,46,522021⟩,⟨-74531,65429,472830,440559⟩,⟨⟨305791,106982,129323,-417541⟩,⟨106982,882879,-69347,846668⟩,⟨129323,-69347,951642,465380⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges068 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank068 : scan 3925 last068 ranges068 3906 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
