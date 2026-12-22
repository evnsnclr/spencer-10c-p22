import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 115 -/

namespace Spencer.Empirical.A269673.Check

def last115 : Slice := ⟨297157,⟨-2,81183,0,269279⟩,⟨-51675,2,165937,0⟩,⟨-26075,5301,93142,1⟩,⟨⟨998490,-847,911,-24139⟩,⟨-847,995533,33629,-65235⟩,⟨911,33629,723709,-278126⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges115 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank115 : scan 9375 last115 ranges115 9062 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
