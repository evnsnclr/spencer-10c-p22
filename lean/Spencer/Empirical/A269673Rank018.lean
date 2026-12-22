import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 18 -/

namespace Spencer.Empirical.A269673.Check

def last018 : Slice := ⟨475640,⟨-133336,517046,1789168,5564879⟩,⟨-261951,27370,10,367238⟩,⟨-76810,37175,474547,279150⟩,⟨⟨571004,-67058,-70886,-1827003⟩,⟨-67058,976959,-8231,531458⟩,⟨-70886,-8231,987374,340247⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges018 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank018 : scan 859 last018 ranges018 781 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
