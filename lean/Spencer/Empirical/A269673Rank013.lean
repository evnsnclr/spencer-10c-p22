import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 13 -/

namespace Spencer.Empirical.A269673.Check

def last013 : Slice := ⟨352430,⟨-135472,501018,2051542,6592557⟩,⟨-261280,24955,46,377884⟩,⟨-73967,44778,131224,395054⟩,⟨⟨688824,-65648,-49676,-2172447⟩,⟨-65648,983979,-9959,361850⟩,⟨-49676,-9959,991720,78401⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges013 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank013 : scan 507 last013 ranges013 468 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
