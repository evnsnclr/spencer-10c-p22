import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 47 -/

namespace Spencer.Empirical.A269673.Check

def last047 : Slice := ⟨908816,⟨-54032,441028,400749,1799772⟩,⟨-261811,78253,46,580401⟩,⟨-75194,77078,526426,571683⟩,⟨⟨235788,96348,119111,-378184⟩,⟨96348,912948,-59995,882048⟩,⟨119111,-59995,954264,595379⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 6250, 6875, 7031, 7109, 7187, 7500],[2500, 5000, 7500],[5000, 6250, 6562, 6875, 7500],[5000, 6250, 7500]⟩⟩
def ranges047 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank047 : scan 3359 last047 ranges047 3281 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
