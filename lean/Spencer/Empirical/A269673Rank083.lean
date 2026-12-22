import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 83 -/

namespace Spencer.Empirical.A269673.Check

def last083 : Slice := ⟨788868,⟨-8806,400534,53981,1218603⟩,⟨-239580,77535,10,475399⟩,⟨-70679,48908,433348,297877⟩,⟨⟨376759,137922,133325,-358031⟩,⟨137922,883377,-60571,759726⟩,⟨133325,-60571,960269,265080⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000],[5000]⟩⟩
def ranges083 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank083 : scan 4531 last083 ranges083 4453 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
