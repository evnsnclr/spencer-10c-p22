import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 7 -/

namespace Spencer.Empirical.A269673.Check

def last007 : Slice := ⟨219681,⟨-135524,494496,2208212,7775912⟩,⟨-261594,21881,46,362298⟩,⟨-72503,46901,189,436292⟩,⟨⟨801849,-45048,-31291,-2441028⟩,⟨-45048,989759,-7114,199106⟩,⟨-31291,-7114,995059,-102486⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[2500, 5000, 7500, 8750],[2500, 5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500, 8750]⟩⟩
def ranges007 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank007 : scan 273 last007 ranges007 234 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
