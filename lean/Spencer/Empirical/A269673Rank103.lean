import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 103 -/

namespace Spencer.Empirical.A269673.Check

def last103 : Slice := ⟨488912,⟨-2,248674,0,739667⟩,⟨-168324,31974,166509,145573⟩,⟨-36603,13867,166649,1⟩,⟨⟨788475,69816,145798,-88782⟩,⟨69816,960065,-20459,328948⟩,⟨145798,-20459,777083,-489330⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 7500],[2500, 5000, 7500],[5000],[5000]⟩⟩
def ranges103 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank103 : scan 6875 last103 ranges103 6718 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
