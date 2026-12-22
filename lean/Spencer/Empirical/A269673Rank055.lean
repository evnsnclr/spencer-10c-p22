import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 55 -/

namespace Spencer.Empirical.A269673.Check

def last055 : Slice := ⟨904052,⟨-39939,428214,280557,1568602⟩,⟨-258034,77805,1,546572⟩,⟨-75136,71581,495050,502848⟩,⟨⟨285326,93675,124618,-461470⟩,⟨93675,893387,-76663,895107⟩,⟨124618,-76663,939529,525831⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7031, 7187, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges055 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank055 : scan 3671 last055 ranges055 3632 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
