import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 92 -/

namespace Spencer.Empirical.A269673.Check

def last092 : Slice := ⟨647176,⟨-2,368774,0,1063535⟩,⟨-215757,72696,10,403747⟩,⟨-59414,22518,329969,113279⟩,⟨⟨505110,172684,99312,-325103⟩,⟨172684,891854,-45325,595085⟩,⟨99312,-45325,977692,49433⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges092 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank092 : scan 5234 last092 ranges092 5156 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
