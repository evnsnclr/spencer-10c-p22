import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 42 -/

namespace Spencer.Empirical.A269673.Check

def last042 : Slice := ⟨881510,⟨-68587,457959,546966,2145384⟩,⟨-263670,77341,22,616774⟩,⟨-74937,78441,591657,623616⟩,⟨⟨284564,67200,104552,-630339⟩,⟨67200,928758,-61123,1001723⟩,⟨104552,-61123,944186,578593⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 6250, 7500]⟩⟩
def ranges042 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank042 : scan 2968 last042 ranges042 2890 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
