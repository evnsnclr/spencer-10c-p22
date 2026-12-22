import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 85 -/

namespace Spencer.Empirical.A269673.Check

def last085 : Slice := ⟨757962,⟨-3560,394530,21324,1169585⟩,⟨-234724,77031,22,461657⟩,⟨-68802,43210,412271,255841⟩,⟨⟨406789,146391,126052,-357676⟩,⟨146391,881987,-59069,730744⟩,⟨126052,-59069,963667,220317⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000],[5000]⟩⟩
def ranges085 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank085 : scan 4687 last085 ranges085 4609 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
