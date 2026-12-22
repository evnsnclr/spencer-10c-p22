import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 20 -/

namespace Spencer.Empirical.A269673.Check

def last020 : Slice := ⟨521406,⟨-129768,522094,1657591,5317686⟩,⟨-262326,27842,46,355610⟩,⟨-77687,37890,709531,294924⟩,⟨⟨529792,-61005,-67202,-1697930⟩,⟨-61005,975231,-6977,638696⟩,⟨-67202,-6977,987467,406921⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges020 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank020 : scan 1015 last020 ranges020 937 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
