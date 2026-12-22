import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 3 -/

namespace Spencer.Empirical.A269673.Check

def last003 : Slice := ⟨120210,⟨-138345,500850,2251845,8712767⟩,⟨-262803,19035,46,332424⟩,⟨-74175,44824,15733,413872⟩,⟨⟨903057,-21443,-13821,-2625982⟩,⟨-21443,995257,-3057,107660⟩,⟨-13821,-3057,998029,-100986⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges003 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank003 : scan 117 last003 ranges003 97 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
