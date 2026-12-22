import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 70 -/

namespace Spencer.Empirical.A269673.Check

def last070 : Slice := ⟨879004,⟨-27491,417853,183972,1410482⟩,⟨-252574,77504,10,518704⟩,⟨-74384,64427,470350,431005⟩,⟨⟨310046,108845,129547,-413943⟩,⟨108845,882293,-69267,841860⟩,⟨129547,-69267,951960,453813⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges070 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank070 : scan 3964 last070 ranges070 3945 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
