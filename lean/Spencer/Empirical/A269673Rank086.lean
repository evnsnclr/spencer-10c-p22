import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 86 -/

namespace Spencer.Empirical.A269673.Check

def last086 : Slice := ⟨742064,⟨-1051,391340,6214,1146028⟩,⟨-232173,76683,22,454447⟩,⟨-67720,40271,401328,234720⟩,⟨⟨422832,150842,121844,-357680⟩,⟨150842,881234,-58275,713894⟩,⟨121844,-58275,965473,198128⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[2500, 5000, 7500],[5000],[5000]⟩⟩
def ranges086 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank086 : scan 4765 last086 ranges086 4687 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
