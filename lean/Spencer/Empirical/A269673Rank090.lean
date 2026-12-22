import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 90 -/

namespace Spencer.Empirical.A269673.Check

def last090 : Slice := ⟨677897,⟨-2,376991,0,1109312⟩,⟨-221348,74435,10,422234⟩,⟨-62531,28316,354668,152138⟩,⟨⟨479245,166218,106485,-338243⟩,⟨166218,886070,-50585,638518⟩,⟨106485,-50585,973701,99981⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges090 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank090 : scan 5078 last090 ranges090 5000 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
