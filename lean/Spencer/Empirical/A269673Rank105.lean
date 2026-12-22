import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 105 -/

namespace Spencer.Empirical.A269673.Check

def last105 : Slice := ⟨469601,⟨-2,205604,0,607298⟩,⟨-155307,17971,220010,76561⟩,⟨-33489,24884,142679,28322⟩,⟨⟨854767,29236,157102,36717⟩,⟨29236,991535,-31227,285665⟩,⟨157102,-31227,692724,-441354⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[2500, 5000, 7500],[2500, 5000, 6250, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges105 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank105 : scan 7500 last105 ranges105 7187 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
