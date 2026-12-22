import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 81 -/

namespace Spencer.Empirical.A269673.Check

def last081 : Slice := ⟨817854,⟨-14378,406161,90229,1271818⟩,⟨-244079,77850,10,488604⟩,⟨-72197,54381,451086,340304⟩,⟨⟨356164,128117,131909,-378242⟩,⟨128117,877400,-66463,789170⟩,⟨131909,-66463,956321,332117⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[2500, 5000, 6250, 6875, 7187, 7500],[2500, 5000, 7500],[5000],[5000]⟩⟩
def ranges081 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank081 : scan 4375 last081 ranges081 4296 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
