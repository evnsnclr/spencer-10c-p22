import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 94 -/

namespace Spencer.Empirical.A269673.Check

def last094 : Slice := ⟨604767,⟨-2,359825,0,1017472⟩,⟨-210159,71031,22,382513⟩,⟨-56049,17282,301811,76810⟩,⟨⟨540432,175250,92801,-320504⟩,⟨175250,893904,-40890,553553⟩,⟨92801,-40890,972814,-1257⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges094 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank094 : scan 5468 last094 ranges094 5312 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
