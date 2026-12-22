import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 113 -/

namespace Spencer.Empirical.A269673.Check

def last113 : Slice := ⟨329141,⟨-2,100621,0,314376⟩,⟨-81411,2,238416,0⟩,⟨-13210,22088,49868,6865⟩,⟨⟨992945,-3324,45411,60516⟩,⟨-3324,998381,20852,56391⟩,⟨45411,20852,702114,-334934⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges113 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank113 : scan 8750 last113 ranges113 8593 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
