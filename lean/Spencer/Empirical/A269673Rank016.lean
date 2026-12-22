import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 16 -/

namespace Spencer.Empirical.A269673.Check

def last016 : Slice := ⟨420524,⟨-135935,510259,1921031,6057737⟩,⟨-261660,26485,22,374254⟩,⟨-75620,41228,423430,338802⟩,⟨⟨620578,-68741,-66564,-1969337⟩,⟨-68741,978847,-10205,437018⟩,⟨-66564,-10205,987554,236764⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 7500],[5000, 7500],[5000, 7500, 8750],[5000, 7500]⟩⟩
def ranges016 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank016 : scan 703 last016 ranges016 625 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
