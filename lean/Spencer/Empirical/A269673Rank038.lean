import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 38 -/

namespace Spencer.Empirical.A269673.Check

def last038 : Slice := ⟨840965,⟨-79231,473655,672194,2501677⟩,⟨-263988,75218,94,638148⟩,⟨-75082,76458,636670,639632⟩,⟨⟨304993,59651,90236,-747481⟩,⟨59651,939946,-50700,1039859⟩,⟨90236,-50700,954674,573006⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000, 7500],[5000, 6250, 7500]⟩⟩
def ranges038 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank038 : scan 2656 last038 ranges038 2578 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
