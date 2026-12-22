import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 35 -/

namespace Spencer.Empirical.A269673.Check

def last035 : Slice := ⟨775310,⟨-93117,494748,844070,2941893⟩,⟨-263845,71060,46,644126⟩,⟨-75974,72498,671385,635258⟩,⟨⟨315705,38333,63951,-874709⟩,⟨38333,949298,-40346,1073281⟩,⟨63951,-40346,966188,528026⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges035 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank035 : scan 2343 last035 ranges035 2187 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
