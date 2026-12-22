import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 32 -/

namespace Spencer.Empirical.A269673.Check

def last032 : Slice := ⟨717505,⟨-101456,510238,1005393,3457639⟩,⟨-263386,62317,46,617531⟩,⟨-77075,64337,723264,589655⟩,⟨⟨363239,10442,26221,-1087233⟩,⟨10442,963518,-25685,1044246⟩,⟨26221,-25685,975082,431898⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges032 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank032 : scan 1953 last032 ranges032 1875 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
