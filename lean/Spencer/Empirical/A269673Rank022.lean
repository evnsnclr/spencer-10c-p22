import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 22 -/

namespace Spencer.Empirical.A269673.Check

def last022 : Slice := ⟨560531,⟨-125548,524830,1530143,4924009⟩,⟨-262636,30741,46,374642⟩,⟨-78155,42174,735471,358214⟩,⟨⟨488999,-50679,-52987,-1557848⟩,⟨-50679,977323,-5276,724083⟩,⟨-52987,-5276,987887,395847⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges022 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank022 : scan 1171 last022 ranges022 1093 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
