import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 43 -/

namespace Spencer.Empirical.A269673.Check

def last043 : Slice := ⟨889281,⟨-65788,454327,516889,2068327⟩,⟨-263448,77652,4,610105⟩,⟨-74984,78523,576780,615880⟩,⟨⟨277203,71043,108442,-591400⟩,⟨71043,925948,-61806,983758⟩,⟨108442,-61806,944228,583993⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000, 6250, 6875, 7500],[5000, 6250, 7500]⟩⟩
def ranges043 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank043 : scan 3046 last043 ranges043 2968 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
