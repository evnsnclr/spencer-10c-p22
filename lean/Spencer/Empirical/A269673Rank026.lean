import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 26 -/

namespace Spencer.Empirical.A269673.Check

def last026 : Slice := ⟨627442,⟨-116062,524493,1295337,4385611⟩,⟨-262943,45251,46,505016⟩,⟨-78294,51363,754163,471256⟩,⟨⟨432938,-23275,-20280,-1366096⟩,⟨-23275,970669,-12101,892874⟩,⟨-20280,-12101,982680,433036⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges026 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank026 : scan 1484 last026 ranges026 1406 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
