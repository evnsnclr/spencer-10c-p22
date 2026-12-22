import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 119 -/

namespace Spencer.Empirical.A269673.Check

def last119 : Slice := ⟨379139,⟨-2,51343,0,150725⟩,⟨-38747,2,131336,0⟩,⟨-48860,2,164473,0⟩,⟨⟨989058,-3936,60857,-34324⟩,⟨-3936,998584,21893,-133009⟩,⟨60857,21893,661536,-215998⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500, 8750],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges119 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank119 : scan 10000 last119 ranges119 9843 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
