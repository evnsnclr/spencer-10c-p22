import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 69 -/

namespace Spencer.Empirical.A269673.Check

def last069 : Slice := ⟨881149,⟨-28273,418505,189794,1419446⟩,⟨-252985,77517,46,520388⟩,⟨-74462,64954,471495,435910⟩,⟨⟨307657,107901,129468,-415324⟩,⟨107901,882547,-69320,844325⟩,⟨129468,-69320,951792,459487⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges069 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank069 : scan 3945 last069 ranges069 3925 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
