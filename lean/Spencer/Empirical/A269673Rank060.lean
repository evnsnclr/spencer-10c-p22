import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 60 -/

namespace Spencer.Empirical.A269673.Check

def last060 : Slice := ⟨897641,⟨-35154,424244,242910,1504132⟩,⟨-256217,77534,46,535766⟩,⟨-74960,69032,484465,477019⟩,⟨⟨292816,99722,127972,-438040⟩,⟨99722,888045,-70963,869451⟩,⟨127972,-70963,948033,503903⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges060 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank060 : scan 3769 last060 ranges060 3750 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
