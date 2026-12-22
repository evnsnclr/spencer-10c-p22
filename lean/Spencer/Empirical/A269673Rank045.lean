import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 45 -/

namespace Spencer.Empirical.A269673.Check

def last045 : Slice := ⟨901526,⟨-59989,447404,457708,1925466⟩,⟨-262788,78068,22,595651⟩,⟨-75099,78145,549696,596240⟩,⟨⟨246870,89890,112738,-445026⟩,⟨89890,921391,-58298,909522⟩,⟨112738,-58298,953394,611340⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 6562, 6875, 7500],[5000, 6250, 7500]⟩⟩
def ranges045 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank045 : scan 3203 last045 ranges045 3125 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
