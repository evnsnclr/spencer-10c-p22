import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 5 -/

namespace Spencer.Empirical.A269673.Check

def last005 : Slice := ⟨165253,⟨-136601,496576,2239713,8437345⟩,⟨-262175,20503,46,350388⟩,⟨-73110,46429,4576,433848⟩,⟨⟨849512,-34249,-23496,-2527605⟩,⟨-34249,992205,-5347,129548⟩,⟨-23496,-5347,996332,-141359⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[2500, 5000, 7500, 8750],[2500, 5000, 7500, 8750],[2500, 5000, 7500, 8125, 8750],[5000, 7500, 8125, 8750]⟩⟩
def ranges005 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank005 : scan 195 last005 ranges005 156 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
