import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 59 -/

namespace Spencer.Empirical.A269673.Check

def last059 : Slice := ⟨899044,⟨-35951,424909,249204,1514622⟩,⟨-256545,77555,10,537619⟩,⟨-74998,69455,485991,481466⟩,⟨⟨291939,98693,127566,-442775⟩,⟨98693,889311,-72035,874090⟩,⟨127566,-72035,946417,507525⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges059 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank059 : scan 3750 last059 ranges059 3730 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
