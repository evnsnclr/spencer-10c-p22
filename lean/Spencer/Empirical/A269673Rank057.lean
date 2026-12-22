import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 57 -/

namespace Spencer.Empirical.A269673.Check

def last057 : Slice := ⟨901746,⟨-37536,426248,261947,1536176⟩,⟨-257177,77574,22,541371⟩,⟨-75064,70258,489805,490311⟩,⟨⟨290249,96721,126913,-451565⟩,⟨96721,891827,-73417,882308⟩,⟨126913,-73417,944009,514534⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges057 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank057 : scan 3710 last057 ranges057 3690 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
