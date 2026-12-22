import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 65 -/

namespace Spencer.Empirical.A269673.Check

def last065 : Slice := ⟨889224,⟨-31330,421050,213006,1455686⟩,⟨-254505,77521,46,527072⟩,⟨-74722,66876,476835,454674⟩,⟨⟨299859,104276,128788,-423517⟩,⟨104276,883795,-69401,853764⟩,⟨128788,-69401,951258,482302⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges065 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank065 : scan 3867 last065 ranges065 3847 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
