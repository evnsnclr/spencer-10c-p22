import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 87 -/

namespace Spencer.Empirical.A269673.Check

def last087 : Slice := ⟨726020,⟨-2,388010,0,1123045⟩,⟨-229553,76259,22,446949⟩,⟨-66543,37284,389861,213627⟩,⟨⟨433066,155558,121595,-346725⟩,⟨155558,886283,-54653,695310⟩,⟨121595,-54653,967476,163972⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges087 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank087 : scan 4843 last087 ranges087 4765 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
