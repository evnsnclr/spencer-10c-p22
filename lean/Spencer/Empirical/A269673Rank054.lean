import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 54 -/

namespace Spencer.Empirical.A269673.Check

def last054 : Slice := ⟨906030,⟨-41488,429554,293381,1590917⟩,⟨-258572,77821,10,550314⟩,⟨-75171,72290,498961,511203⟩,⟨⟨283619,92046,124097,-468329⟩,⟨92046,895312,-76557,901117⟩,⟨124097,-76557,938763,532596⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7187, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges054 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank054 : scan 3632 last054 ranges054 3593 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
