import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 61 -/

namespace Spencer.Empirical.A269673.Check

def last061 : Slice := ⟨896084,⟨-34407,423615,236958,1494596⟩,⟨-255897,77534,22,533990⟩,⟨-74920,68639,482939,472722⟩,⟨⟨293645,100671,128218,-433877⟩,⟨100671,886830,-70312,865569⟩,⟨128218,-70312,949174,500152⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges061 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank061 : scan 3789 last061 ranges061 3769 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
