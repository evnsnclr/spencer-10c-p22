import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 72 -/

namespace Spencer.Empirical.A269673.Check

def last072 : Slice := ⟨874390,⟨-25977,416582,172757,1393362⟩,⟨-251750,77497,22,515410⟩,⟨-74219,63384,467870,421301⟩,⟨⟨314647,110761,129654,-410815⟩,⟨110761,881742,-69150,836941⟩,⟨129654,-69150,952326,442097⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges072 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank072 : scan 4003 last072 ranges072 3984 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
