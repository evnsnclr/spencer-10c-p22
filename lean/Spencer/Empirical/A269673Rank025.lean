import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 25 -/

namespace Spencer.Empirical.A269673.Check

def last025 : Slice := ⟨611694,⟨-118487,525191,1350774,4557463⟩,⟨-262893,41797,46,476477⟩,⟨-78322,49062,751206,445259⟩,⟨⟨446016,-29786,-28564,-1414082⟩,⟨-29786,972812,-9971,853245⟩,⟨-28564,-9971,983462,423199⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges025 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank025 : scan 1406 last025 ranges025 1328 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
