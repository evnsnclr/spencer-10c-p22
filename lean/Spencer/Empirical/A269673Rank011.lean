import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 11 -/

namespace Spencer.Empirical.A269673.Check

def last011 : Slice := ⟨312799,⟨-135407,497763,2110705,6952665⟩,⟨-261188,24107,22,375745⟩,⟨-73254,46059,107573,416932⟩,⟨⟨721094,-61920,-42967,-2258885⟩,⟨-61920,986253,-9539,347777⟩,⟨-42967,-9539,993381,-25106⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges011 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank011 : scan 429 last011 ranges011 390 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
