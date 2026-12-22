import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 79 -/

namespace Spencer.Empirical.A269673.Check

def last079 : Slice := ⟨837984,⟨-17163,408837,109665,1300047⟩,⟨-246157,77564,46,495663⟩,⟨-72829,56681,454710,361420⟩,⟨⟨346769,123218,130596,-392319⟩,⟨123218,878762,-67552,802743⟩,⟨130596,-67552,955094,365615⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges079 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank079 : scan 4257 last079 ranges079 4218 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
