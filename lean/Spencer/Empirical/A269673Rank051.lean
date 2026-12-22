import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 51 -/

namespace Spencer.Empirical.A269673.Check

def last051 : Slice := ⟨909967,⟨-46121,433685,332781,1663206⟩,⟨-260003,77850,46,561735⟩,⟨-75219,74208,510786,535450⟩,⟨⟨280475,87610,122107,-491391⟩,⟨87610,901713,-75612,918051⟩,⟨122107,-75612,937057,550418⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 6875, 7500],[5000, 7500]⟩⟩
def ranges051 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank051 : scan 3515 last051 ranges051 3476 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
