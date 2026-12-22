import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 0 -/

namespace Spencer.Empirical.A269673.Check

def last000 : Slice := ⟨38345,⟨-142156,513891,2249238,9386919⟩,⟨-264301,17485,22,306624⟩,⟨-77319,41644,34544,367876⟩,⟨⟨965040,-7589,-4678,-2715409⟩,⟨-7589,998353,-1015,61055⟩,⟨-4678,-1015,999374,-129197⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000, 7500],[2500, 5000, 7500],[2500, 5000, 7500],[2500, 5000, 7500],[2500, 5000, 7500, 8750],[2500, 5000, 7500, 8750],[2500, 5000, 7500, 8750],[2500, 5000, 7500, 8750]⟩⟩
def ranges000 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank000 : scan 39 last000 ranges000 0 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
