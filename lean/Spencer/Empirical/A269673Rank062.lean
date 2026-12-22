import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 62 -/

namespace Spencer.Empirical.A269673.Check

def last062 : Slice := ⟨894527,⟨-33612,422954,230754,1484296⟩,⟨-255552,77513,22,532165⟩,⟨-74875,68193,481413,468179⟩,⟨⟨294981,101631,128462,-430460⟩,⟨101631,885825,-69639,861723⟩,⟨128462,-69639,950266,496175⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges062 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank062 : scan 3808 last062 ranges062 3789 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
