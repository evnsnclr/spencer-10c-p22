import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 110 -/

namespace Spencer.Empirical.A269673.Check

def last110 : Slice := ⟨392768,⟨-2,128628,0,399779⟩,⟨-111857,2,293157,0⟩,⟨-14630,28944,57695,27284⟩,⟨⟨966254,-191,107590,117465⟩,⟨-191,999986,438,125950⟩,⟨107590,438,654816,-361977⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000],[5000],[5000],[5000]⟩⟩
def ranges110 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank110 : scan 8281 last110 ranges110 8125 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
