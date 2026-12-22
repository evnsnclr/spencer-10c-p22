import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 52 -/

namespace Spencer.Empirical.A269673.Check

def last052 : Slice := ⟨908989,⟨-44581,432288,319501,1638219⟩,⟨-259556,77844,22,557902⟩,⟨-75210,73578,507257,527331⟩,⟨⟨281437,88952,122905,-484082⟩,⟨88952,899452,-76183,913299⟩,⟨122905,-76183,937326,544465⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 6875, 7500],[5000, 7500]⟩⟩
def ranges052 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank052 : scan 3554 last052 ranges052 3515 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
