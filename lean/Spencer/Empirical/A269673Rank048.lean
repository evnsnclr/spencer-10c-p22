import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 48 -/

namespace Spencer.Empirical.A269673.Check

def last048 : Slice := ⟨910529,⟨-50706,438014,373473,1742552⟩,⟨-261170,77839,22,573329⟩,⟨-75208,75805,521086,558347⟩,⟨⟨277736,84446,119523,-509434⟩,⟨84446,908164,-71893,927513⟩,⟨119523,-71893,939106,567556⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 6250, 6875, 7500],[5000, 7500]⟩⟩
def ranges048 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank048 : scan 3398 last048 ranges048 3359 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
