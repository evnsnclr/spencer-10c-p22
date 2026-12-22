import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 15 -/

namespace Spencer.Empirical.A269673.Check

def last015 : Slice := ⟨388059,⟨-136822,506564,1986382,6336210⟩,⟨-261499,25921,46,376293⟩,⟨-74998,43142,398253,368485⟩,⟨⟨646097,-68231,-59092,-2045194⟩,⟨-68231,980864,-10108,404054⟩,⟨-59092,-10108,989422,195372⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 7500, 8750],[5000, 7500, 8750],[5000, 7500, 7812, 8125, 8750],[5000, 7500, 8125, 8750]⟩⟩
def ranges015 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank015 : scan 625 last015 ranges015 546 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
