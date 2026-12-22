import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 50 -/

namespace Spencer.Empirical.A269673.Check

def last050 : Slice := ⟨910610,⟨-47656,435104,346210,1688764⟩,⟨-260420,77852,4,565585⟩,⟨-75222,74789,513456,543335⟩,⟨⟨278845,86662,121008,-495653⟩,⟨86662,904180,-74334,919808⟩,⟨121008,-74334,937687,557703⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 6875, 7500],[5000, 7500]⟩⟩
def ranges050 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank050 : scan 3476 last050 ranges050 3437 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
