import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 24 -/

namespace Spencer.Empirical.A269673.Check

def last024 : Slice := ⟨595449,⟨-120893,525433,1408407,4653165⟩,⟨-262829,38202,46,445029⟩,⟨-78321,46765,750730,417718⟩,⟨⟨455566,-37597,-37172,-1445854⟩,⟨-37597,976688,-6030,806837⟩,⟨-37172,-6030,986637,407265⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges024 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank024 : scan 1328 last024 ranges024 1250 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
