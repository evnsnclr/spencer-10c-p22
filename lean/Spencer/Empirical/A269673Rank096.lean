import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 96 -/

namespace Spencer.Empirical.A269673.Check

def last096 : Slice := ⟨557821,⟨-2,339529,0,967405⟩,⟨-199264,64981,4,336260⟩,⟨-48217,8144,249502,13683⟩,⟨⟨625045,162064,109261,-327698⟩,⟨162064,904592,-25980,492087⟩,⟨109261,-25980,926699,-197479⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges096 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank096 : scan 5781 last096 ranges096 5625 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
