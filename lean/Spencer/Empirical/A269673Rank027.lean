import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 27 -/

namespace Spencer.Empirical.A269673.Check

def last027 : Slice := ⟨642831,⟨-113636,523249,1242187,4218671⟩,⟨-262984,48541,10,530598⟩,⟨-78202,53639,754926,495589⟩,⟨⟨419730,-16715,-11396,-1314663⟩,⟨-16715,969244,-13924,928507⟩,⟨-11396,-13924,982025,440017⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges027 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank027 : scan 1562 last027 ranges027 1484 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
