import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 107 -/

namespace Spencer.Empirical.A269673.Check

def last107 : Slice := ⟨447296,⟨-2,164449,0,500868⟩,⟨-137317,7025,287626,28993⟩,⟨-23580,28523,97338,35201⟩,⟨⟨913604,10502,159455,91236⟩,⟨10502,998534,-22507,207379⟩,⟨159455,-22507,654136,-401755⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000],[5000, 7500]⟩⟩
def ranges107 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank107 : scan 7812 last107 ranges107 7656 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
