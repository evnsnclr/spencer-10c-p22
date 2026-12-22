import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 112 -/

namespace Spencer.Empirical.A269673.Check

def last112 : Slice := ⟨349326,⟨-2,109043,0,340269⟩,⟨-91801,2,259587,0⟩,⟨-12067,25539,46213,10298⟩,⟨⟨988814,-2603,58502,108226⟩,⟨-2603,999389,13392,85493⟩,⟨58502,13392,685594,-349901⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges112 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank112 : scan 8593 last112 ranges112 8437 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
