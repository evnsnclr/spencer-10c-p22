import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 23 -/

namespace Spencer.Empirical.A269673.Check

def last023 : Slice := ⟨578317,⟨-123305,525318,1468703,4738996⟩,⟨-262746,34544,94,411436⟩,⟨-78277,44466,744627,388775⟩,⟨⟨470119,-44578,-45296,-1494525⟩,⟨-44578,977934,-4753,764458⟩,⟨-45296,-4753,987922,397943⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges023 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank023 : scan 1250 last023 ranges023 1171 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
