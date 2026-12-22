import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 33 -/

namespace Spencer.Empirical.A269673.Check

def last033 : Slice := ⟨732151,⟨-99037,506639,963459,3320311⟩,⟨-263482,64455,46,627026⟩,⟨-76788,66218,711057,602612⟩,⟨⟨357013,15614,35945,-1058792⟩,⟨15614,959987,-31765,1068197⟩,⟨35945,-31765,971486,441452⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges033 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank033 : scan 2031 last033 ranges033 1953 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
