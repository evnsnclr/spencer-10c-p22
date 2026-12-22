import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 8 -/

namespace Spencer.Empirical.A269673.Check

def last008 : Slice := ⟨244840,⟨-135077,494684,2187767,7474992⟩,⟨-261389,22498,46,366803⟩,⟨-72547,46956,380,435290⟩,⟨⟨780012,-49839,-34712,-2395878⟩,⟨-49839,988709,-7864,235804⟩,⟨-34712,-7864,994523,-82814⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500, 8750],[5000, 7500]⟩⟩
def ranges008 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank008 : scan 312 last008 ranges008 273 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
