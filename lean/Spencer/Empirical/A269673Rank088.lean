import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 88 -/

namespace Spencer.Empirical.A269673.Check

def last088 : Slice := ⟨709938,⟨-2,384529,0,1101682⟩,⟨-226874,75750,22,439123⟩,⟨-65304,34252,378558,192675⟩,⟨⟨446281,159263,118018,-341445⟩,⟨159263,887825,-52593,677469⟩,⟨118018,-52593,969606,138828⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges088 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank088 : scan 4921 last088 ranges088 4843 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
