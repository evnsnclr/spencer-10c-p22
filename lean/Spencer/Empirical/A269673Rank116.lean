import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 116 -/

namespace Spencer.Empirical.A269673.Check

def last116 : Slice := ⟨303074,⟨-2,71097,0,236001⟩,⟨-36228,2,121687,0⟩,⟨-32784,2,115556,0⟩,⟨⟨999901,-502,3703,-20400⟩,⟨-502,996359,31424,-87992⟩,⟨3703,31424,715806,-268125⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges116 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank116 : scan 9531 last116 ranges116 9375 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
