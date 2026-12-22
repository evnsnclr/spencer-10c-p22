import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 99 -/

namespace Spencer.Empirical.A269673.Check

def last099 : Slice := ⟨512385,⟨-2,303781,0,886534⟩,⟨-184866,52382,33186,256071⟩,⟨-34459,8212,168449,1⟩,⟨⟨699734,127017,130081,-259828⟩,⟨127017,924285,-13932,403031⟩,⟨130081,-13932,866836,-392493⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 6250, 6875, 7500],[5000],[5000]⟩⟩
def ranges099 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank099 : scan 6250 last099 ranges099 6093 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
