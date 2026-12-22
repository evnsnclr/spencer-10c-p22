import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 75 -/

namespace Spencer.Empirical.A269673.Check

def last075 : Slice := ⟨861593,⟨-23036,414032,150825,1360319⟩,⟨-250008,77672,46,508580⟩,⟨-73835,61387,463103,401554⟩,⟨⟨322228,115175,129718,-398883⟩,⟨115175,880026,-68858,826532⟩,⟨129718,-68858,953345,412600⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7187, 7500],[5000, 7500],[5000, 7500],[5000]⟩⟩
def ranges075 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank075 : scan 4101 last075 ranges075 4062 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
