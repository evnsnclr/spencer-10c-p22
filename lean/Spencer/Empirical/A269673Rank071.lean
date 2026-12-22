import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 71 -/

namespace Spencer.Empirical.A269673.Check

def last071 : Slice := ⟨876673,⟨-26756,417234,178478,1402090⟩,⟨-252177,77511,46,517080⟩,⟨-74306,63932,469206,426285⟩,⟨⟨312092,109791,129632,-411976⟩,⟨109791,881981,-69220,839468⟩,⟨129632,-69220,952135,447844⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges071 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank071 : scan 3984 last071 ranges071 3964 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
