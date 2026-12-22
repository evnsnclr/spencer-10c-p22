import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 76 -/

namespace Spencer.Empirical.A269673.Check

def last076 : Slice := ⟨856046,⟨-21549,412748,140223,1344678⟩,⟨-249090,77652,22,505337⟩,⟨-73614,60264,461195,391698⟩,⟨⟨327975,117273,129416,-397261⟩,⟨117273,879591,-68622,821165⟩,⟨129416,-68622,953871,400491⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7187, 7500],[5000, 7500],[5000, 7500],[5000]⟩⟩
def ranges076 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank076 : scan 4140 last076 ranges076 4101 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
