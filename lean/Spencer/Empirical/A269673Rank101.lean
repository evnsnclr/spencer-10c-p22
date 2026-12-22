import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 101 -/

namespace Spencer.Empirical.A269673.Check

def last101 : Slice := ⟨497078,⟨-2,276940,0,804900⟩,⟨-176443,42323,86210,199553⟩,⟨-35251,10605,166208,4⟩,⟨⟨742454,99156,139001,-178334⟩,⟨99156,941976,-15317,363777⟩,⟨139001,-15317,824507,-463893⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 6250, 7500],[5000],[5000]⟩⟩
def ranges101 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank101 : scan 6562 last101 ranges101 6406 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
