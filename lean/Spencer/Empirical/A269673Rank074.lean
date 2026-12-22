import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 74 -/

namespace Spencer.Empirical.A269673.Check

def last074 : Slice := ⟨866887,⟨-24535,415309,161633,1376722⟩,⟨-250895,77687,46,511829⟩,⟨-74037,62472,465391,411282⟩,⟨⟨316800,113135,129906,-400884⟩,⟨113135,880483,-69068,831707⟩,⟨129906,-69068,952858,424597⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7031, 7187, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges074 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank074 : scan 4062 last074 ranges074 4023 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
