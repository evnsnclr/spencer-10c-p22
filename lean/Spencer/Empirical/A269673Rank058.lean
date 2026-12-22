import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 58 -/

namespace Spencer.Empirical.A269673.Check

def last058 : Slice := ⟨900437,⟨-36743,425577,255553,1525304⟩,⟨-256865,77565,10,539491⟩,⟨-75033,69856,487517,485871⟩,⟨⟨291086,97697,127235,-447224⟩,⟨97697,890575,-72780,878272⟩,⟨127235,-72780,945154,511097⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges058 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank058 : scan 3730 last058 ranges058 3710 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
