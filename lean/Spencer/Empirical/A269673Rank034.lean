import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 34 -/

namespace Spencer.Empirical.A269673.Check

def last034 : Slice := ⟨746697,⟨-98112,502825,920755,3187559⟩,⟨-263673,68101,46,639102⟩,⟨-76504,69635,698850,622705⟩,⟨⟨332332,26406,50249,-962224⟩,⟨26406,954650,-36606,1083979⟩,⟨50249,-36606,969085,488065⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 3750, 5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges034 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank034 : scan 2187 last034 ranges034 2031 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
