import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 67 -/

namespace Spencer.Empirical.A269673.Check

def last067 : Slice := ⟨885335,⟨-29799,419776,201306,1437376⟩,⟨-253761,77520,46,523714⟩,⟨-74600,65936,474165,445375⟩,⟨⟨303580,106064,129187,-419166⟩,⟨106064,883151,-69382,849081⟩,⟨129187,-69382,951499,470976⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges067 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank067 : scan 3906 last067 ranges067 3886 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
