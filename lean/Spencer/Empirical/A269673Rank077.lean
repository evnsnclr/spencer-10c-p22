import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 77 -/

namespace Spencer.Empirical.A269673.Check

def last077 : Slice := ⟨850255,⟨-20074,411455,129828,1329420⟩,⟨-248142,77629,22,502107⟩,⟨-73373,59105,458906,381717⟩,⟨⟨334032,119431,128999,-395985⟩,⟨119431,879174,-68363,815576⟩,⟨128999,-68363,954434,388275⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges077 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank077 : scan 4179 last077 ranges077 4140 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
