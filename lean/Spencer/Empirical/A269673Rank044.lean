import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 44 -/

namespace Spencer.Empirical.A269673.Check

def last044 : Slice := ⟨895953,⟨-62943,450823,487242,1995085⟩,⟨-263153,77906,22,603071⟩,⟨-75041,78428,562665,606784⟩,⟨⟨258311,84491,108542,-502673⟩,⟨84491,924503,-58376,929525⟩,⟨108542,-58376,951636,615611⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 6875, 7500],[5000, 6250, 7500]⟩⟩
def ranges044 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank044 : scan 3125 last044 ranges044 3046 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
