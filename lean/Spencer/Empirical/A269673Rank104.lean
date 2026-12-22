import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 104 -/

namespace Spencer.Empirical.A269673.Check

def last104 : Slice := ⟨481884,⟨-2,234216,0,681875⟩,⟨-164201,27273,164602,120056⟩,⟨-36851,18787,162220,7753⟩,⟨⟨813925,53479,149927,-38244⟩,⟨53479,974560,-29199,325404⟩,⟨149927,-29199,732149,-470387⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[2500, 5000, 7500],[1250, 2500, 5000, 6250, 6875, 7500],[5000],[5000, 7500]⟩⟩
def ranges104 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank104 : scan 7187 last104 ranges104 6875 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
