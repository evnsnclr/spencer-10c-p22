import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 19 -/

namespace Spencer.Empirical.A269673.Check

def last019 : Slice := ⟨499511,⟨-131651,519857,1723059,5343626⟩,⟨-262118,27656,22,361940⟩,⟨-77320,35908,498198,262317⟩,⟨⟨548300,-65042,-70664,-1757523⟩,⟨-65042,976712,-6793,584391⟩,⟨-70664,-6793,987869,380860⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges019 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank019 : scan 937 last019 ranges019 859 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
