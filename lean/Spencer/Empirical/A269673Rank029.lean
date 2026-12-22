import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 29 -/

namespace Spencer.Empirical.A269673.Check

def last029 : Slice := ⟨672945,⟨-108768,519270,1141998,3900145⟩,⟨-263100,54593,10,573182⟩,⟨-77856,58054,749013,538918⟩,⟨⟨392917,-3896,6751,-1203031⟩,⟨-3896,969079,-15980,987540⟩,⟨6751,-15980,980873,447878⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges029 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank029 : scan 1718 last029 ranges029 1640 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
