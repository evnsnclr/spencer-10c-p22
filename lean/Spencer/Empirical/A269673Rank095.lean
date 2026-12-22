import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 95 -/

namespace Spencer.Empirical.A269673.Check

def last095 : Slice := ⟨579644,⟨-2,350112,0,1016996⟩,⟨-204644,68281,4,360354⟩,⟨-52290,12356,275943,43450⟩,⟨⟨586464,171078,103813,-328625⟩,⟨171078,901654,-34471,527062⟩,⟨103813,-34471,947189,-105410⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges095 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank095 : scan 5625 last095 ranges095 5468 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
