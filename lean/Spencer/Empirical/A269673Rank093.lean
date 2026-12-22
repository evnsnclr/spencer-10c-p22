import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 93 -/

namespace Spencer.Empirical.A269673.Check

def last093 : Slice := ⟨632468,⟨-2,364392,0,1040647⟩,⟨-212953,71649,10,393820⟩,⟨-57748,19734,317381,94783⟩,⟨⟨521560,174929,92712,-321834⟩,⟨174929,890976,-43974,573127⟩,⟨92712,-43974,979781,33106⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges093 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank093 : scan 5312 last093 ranges093 5234 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
