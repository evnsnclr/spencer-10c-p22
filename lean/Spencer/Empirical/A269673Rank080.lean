import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 80 -/

namespace Spencer.Empirical.A269673.Check

def last080 : Slice := ⟨831528,⟨-15729,407507,99901,1285551⟩,⟨-245129,77523,0,492439⟩,⟨-72524,55419,453184,351122⟩,⟨⟨353437,125538,129947,-391786⟩,⟨125538,878374,-67255,796445⟩,⟨129947,-67255,955724,353288⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges080 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank080 : scan 4296 last080 ranges080 4257 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
