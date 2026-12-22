import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 56 -/

namespace Spencer.Empirical.A269673.Check

def last056 : Slice := ⟨902969,⟨-38284,426889,268069,1546476⟩,⟨-257466,77572,46,543184⟩,⟨-75090,70631,491378,494578⟩,⟨⟨289478,95851,126707,-455297⟩,⟨95851,893000,-73651,885641⟩,⟨126707,-73651,943326,517748⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges056 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank056 : scan 3690 last056 ranges056 3671 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
