import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 78 -/

namespace Spencer.Empirical.A269673.Check

def last078 : Slice := ⟨844231,⟨-18611,410153,119640,1314543⟩,⟨-247164,77600,22,498889⟩,⟨-73111,57911,456951,371620⟩,⟨⟨340375,120961,131130,-393108⟩,⟨120961,879156,-67837,808754⟩,⟨131130,-67837,954495,377868⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges078 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank078 : scan 4218 last078 ranges078 4179 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
