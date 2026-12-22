import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 114 -/

namespace Spencer.Empirical.A269673.Check

def last114 : Slice := ⟨301457,⟨-2,93166,0,298520⟩,⟨-71008,2,214765,0⟩,⟨-18227,17304,66911,4⟩,⟨⟨996483,-3534,32046,25803⟩,⟨-3534,996450,32196,11762⟩,⟨32046,32196,708030,-301007⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges114 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank114 : scan 9062 last114 ranges114 8750 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
