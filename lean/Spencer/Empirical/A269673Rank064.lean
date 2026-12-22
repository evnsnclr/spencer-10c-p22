import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 64 -/

namespace Spencer.Empirical.A269673.Check

def last064 : Slice := ⟨891101,⟨-32074,421672,218782,1465032⟩,⟨-254856,77511,46,528738⟩,⟨-74776,67311,478361,459156⟩,⟨⟨298337,103400,128579,-426165⟩,⟨103400,884273,-69417,856160⟩,⟨128579,-69417,951083,487714⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges064 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank064 : scan 3847 last064 ranges064 3828 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
