import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 4 -/

namespace Spencer.Empirical.A269673.Check

def last004 : Slice := ⟨135867,⟨-137708,499203,2248960,8670042⟩,⟨-262569,19722,46,342557⟩,⟨-73751,45795,12015,426553⟩,⟨⟨875634,-28234,-19165,-2567543⟩,⟨-28234,993590,-4351,97505⟩,⟨-19165,-4351,997047,-160199⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[2500, 3750, 5000, 7500, 8125, 8750],[2500, 5000, 7500, 8125, 8750],[2500, 5000, 7500, 8125, 8750],[2500, 5000, 7500, 8125, 8750]⟩⟩
def ranges004 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank004 : scan 156 last004 ranges004 117 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
