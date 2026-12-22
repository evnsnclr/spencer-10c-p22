import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 73 -/

namespace Spencer.Empirical.A269673.Check

def last073 : Slice := ⟨871916,⟨-25246,415963,167359,1385496⟩,⟨-251337,77503,10,513801⟩,⟨-74133,62870,466917,416503⟩,⟨⟨316861,111733,129680,-409076⟩,⟨111733,881447,-69085,834492⟩,⟨129680,-69085,952526,436058⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges073 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank073 : scan 4023 last073 ranges073 4003 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
