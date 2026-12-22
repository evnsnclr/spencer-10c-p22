import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 40 -/

namespace Spencer.Empirical.A269673.Check

def last040 : Slice := ⟨862966,⟨-74017,465591,608531,2314374⟩,⟨-263926,76520,46,629112⟩,⟨-74947,77783,616166,634710⟩,⟨⟨298966,61292,93939,-705301⟩,⟨61292,932409,-57583,1017675⟩,⟨93939,-57583,948245,578828⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000, 7500],[5000, 6250, 7500]⟩⟩
def ranges040 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank040 : scan 2812 last040 ranges040 2734 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
