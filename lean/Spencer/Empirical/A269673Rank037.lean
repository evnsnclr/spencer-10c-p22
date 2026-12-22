import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 37 -/

namespace Spencer.Empirical.A269673.Check

def last037 : Slice := ⟨828889,⟨-81764,477811,704939,2603147⟩,⟨-263986,74352,0,641033⟩,⟨-75197,75664,647733,640632⟩,⟨⟨303816,54780,85817,-760368⟩,⟨54780,945262,-45274,1045385⟩,⟨85817,-45274,959987,552117⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges037 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank037 : scan 2578 last037 ranges037 2500 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
