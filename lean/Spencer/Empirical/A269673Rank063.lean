import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 63 -/

namespace Spencer.Empirical.A269673.Check

def last063 : Slice := ⟨892809,⟨-32867,422329,224891,1474760⟩,⟨-255217,77520,46,530458⟩,⟨-74829,67778,479887,463791⟩,⟨⟨296397,102508,128523,-427929⟩,⟨102508,884939,-69525,858907⟩,⟨128523,-69525,950714,492050⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges063 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank063 : scan 3828 last063 ranges063 3808 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
