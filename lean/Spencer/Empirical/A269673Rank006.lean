import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 6 -/

namespace Spencer.Empirical.A269673.Check

def last006 : Slice := ⟨193172,⟨-136014,495037,2225717,8109471⟩,⟨-261853,21221,46,356927⟩,⟨-72704,46771,10,436616⟩,⟨⟨824971,-39853,-27547,-2485135⟩,⟨-39853,990926,-6272,163566⟩,⟨-27547,-6272,995665,-122052⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[2500, 5000, 7500, 8750],[2500, 5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500, 8750]⟩⟩
def ranges006 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank006 : scan 234 last006 ranges006 195 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
