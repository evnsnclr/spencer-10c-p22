import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 117 -/

namespace Spencer.Empirical.A269673.Check

def last117 : Slice := ⟨318567,⟨-2,65630,0,215024⟩,⟨-33858,2,117779,0⟩,⟨-39208,2,136391,0⟩,⟨⟨999371,-1458,13055,-13260⟩,⟨-1458,996565,31562,-115824⟩,⟨13055,31562,698115,-258330⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges117 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank117 : scan 9687 last117 ranges117 9531 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
