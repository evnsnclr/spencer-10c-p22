import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 82 -/

namespace Spencer.Empirical.A269673.Check

def last082 : Slice := ⟨803655,⟨-11538,403375,71559,1244353⟩,⟨-241868,77708,22,482020⟩,⟨-71477,51668,443266,319018⟩,⟨⟨366890,133356,133044,-368530⟩,⟨133356,880378,-63549,774422⟩,⟨133044,-63549,958177,297990⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000],[5000]⟩⟩
def ranges082 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank082 : scan 4453 last082 ranges082 4375 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
