import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 108 -/

namespace Spencer.Empirical.A269673.Check

def last108 : Slice := ⟨431719,⟨-2,151795,0,463103⟩,⟨-129696,4217,289533,17134⟩,⟨-20195,29221,82089,34134⟩,⟨⟨933080,6156,146076,107943⟩,⟨6156,999319,-15342,177700⟩,⟨146076,-15342,647812,-384505⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000],[5000, 7500],[5000],[5000, 7500]⟩⟩
def ranges108 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank108 : scan 7968 last108 ranges108 7812 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
