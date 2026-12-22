import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 46 -/

namespace Spencer.Empirical.A269673.Check

def last046 : Slice := ⟨905803,⟨-57033,444156,428995,1860807⟩,⟨-262348,78184,46,588092⟩,⟨-75153,77712,537870,584540⟩,⟨⟨238971,93375,117235,-402148⟩,⟨93375,919543,-59590,897288⟩,⟨117235,-59590,952188,598354⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000, 6250, 6562, 6875, 7500],[5000, 6250, 7500]⟩⟩
def ranges046 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank046 : scan 3281 last046 ranges046 3203 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
