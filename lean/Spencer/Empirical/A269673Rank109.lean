import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 109 -/

namespace Spencer.Empirical.A269673.Check

def last109 : Slice := ⟨413273,⟨-2,139842,0,433920⟩,⟨-121189,1680,304029,6718⟩,⟨-17139,29273,68609,32874⟩,⟨⟨952312,2551,129835,117080⟩,⟨2551,999864,-6945,148331⟩,⟨129835,-6945,646515,-369408⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000],[5000, 7500],[5000],[5000, 7500]⟩⟩
def ranges109 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank109 : scan 8125 last109 ranges109 7968 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
