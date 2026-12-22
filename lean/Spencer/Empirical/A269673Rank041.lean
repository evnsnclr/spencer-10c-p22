import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 41 -/

namespace Spencer.Empirical.A269673.Check

def last041 : Slice := ⟨872712,⟨-71330,461716,577507,2227781⟩,⟨-263827,76984,94,623283⟩,⟨-74923,78204,606535,629896⟩,⟨⟨291463,64299,99366,-666835⟩,⟨64299,930616,-59359,1009984⟩,⟨99366,-59359,946185,579989⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 6250, 7500]⟩⟩
def ranges041 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank041 : scan 2890 last041 ranges041 2812 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
