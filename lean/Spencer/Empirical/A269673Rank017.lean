import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 17 -/

namespace Spencer.Empirical.A269673.Check

def last017 : Slice := ⟨449438,⟨-134780,513807,1855383,5802152⟩,⟨-261815,27000,94,371655⟩,⟨-76236,39217,448607,308737⟩,⟨⟨595173,-68377,-69559,-1897415⟩,⟨-68377,977635,-9405,481274⟩,⟨-69559,-9405,987225,292219⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges017 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank017 : scan 781 last017 ranges017 703 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
