import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 10 -/

namespace Spencer.Empirical.A269673.Check

def last010 : Slice := ⟨291340,⟨-135175,496450,2138445,7150267⟩,⟨-261179,23616,46,373575⟩,⟨-72968,46520,97655,425360⟩,⟨⟨739741,-58293,-40563,-2304374⟩,⟨-58293,986943,-9085,309580⟩,⟨-40563,-9085,993678,-44344⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges010 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank010 : scan 390 last010 ranges010 351 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
