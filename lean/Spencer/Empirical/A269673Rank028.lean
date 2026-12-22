import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 28 -/

namespace Spencer.Empirical.A269673.Check

def last028 : Slice := ⟨657971,⟨-111203,521493,1191089,4056928⟩,⟨-263022,51651,94,553218⟩,⟨-78053,55860,753209,518188⟩,⟨⟨405724,-10211,-2051,-1257532⟩,⟨-10211,969235,-14812,960342⟩,⟨-2051,-14812,981579,445536⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges028 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank028 : scan 1640 last028 ranges028 1562 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
