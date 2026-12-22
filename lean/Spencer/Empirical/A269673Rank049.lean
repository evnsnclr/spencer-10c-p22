import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 49 -/

namespace Spencer.Empirical.A269673.Check

def last049 : Slice := ⟨910890,⟨-49184,436546,359771,1715181⟩,⟨-260809,77848,10,569451⟩,⟨-75217,75321,517080,550967⟩,⟨⟨277941,85682,119986,-501728⟩,⟨85682,906650,-73259,922814⟩,⟨119986,-73259,938040,563737⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 6875, 7500],[5000, 7500]⟩⟩
def ranges049 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank049 : scan 3437 last049 ranges049 3398 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
