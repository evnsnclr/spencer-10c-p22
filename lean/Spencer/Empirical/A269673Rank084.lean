import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 84 -/

namespace Spencer.Empirical.A269673.Check

def last084 : Slice := ⟨773600,⟨-6146,397591,37238,1193999⟩,⟨-237196,77312,22,468626⟩,⟨-69788,46103,422952,276909⟩,⟨⟨391398,142084,129895,-357722⟩,⟨142084,882700,-59834,745979⟩,⟨129895,-59834,961926,242647⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000],[5000]⟩⟩
def ranges084 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank084 : scan 4609 last084 ranges084 4531 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
