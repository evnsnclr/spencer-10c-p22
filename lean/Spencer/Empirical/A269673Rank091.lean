import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 91 -/

namespace Spencer.Empirical.A269673.Check

def last091 : Slice := ⟨662349,⟨-2,372973,0,1086424⟩,⟨-218560,73623,46,413213⟩,⟨-61010,25383,342413,132523⟩,⟨⟨493641,169717,102244,-333224⟩,⟨169717,887721,-48518,616936⟩,⟨102244,-48518,975632,76504⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges091 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank091 : scan 5156 last091 ranges091 5078 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
