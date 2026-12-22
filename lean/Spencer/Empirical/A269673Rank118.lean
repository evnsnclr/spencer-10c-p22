import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 118 -/

namespace Spencer.Empirical.A269673.Check

def last118 : Slice := ⟨344345,⟨-2,59132,0,188115⟩,⟨-36546,2,125487,0⟩,⟨-44805,2,153849,0⟩,⟨⟨996486,-3352,33285,-19381⟩,⟨-3352,996801,31658,-141794⟩,⟨33285,31658,681049,-243203⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500, 8750],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges118 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank118 : scan 9843 last118 ranges118 9687 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
