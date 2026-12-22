import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 106 -/

namespace Spencer.Empirical.A269673.Check

def last106 : Slice := ⟨459899,⟨-2,177713,0,540159⟩,⟨-144093,10183,280760,42694⟩,⟨-27029,27049,113335,33603⟩,⟨⟨889243,15126,162514,76909⟩,⟨15126,997615,-27604,236666⟩,⟨162514,-27604,669789,-422306⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000],[5000, 7500]⟩⟩
def ranges106 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank106 : scan 7656 last106 ranges106 7500 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
