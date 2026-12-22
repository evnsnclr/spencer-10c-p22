import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 1 -/

namespace Spencer.Empirical.A269673.Check

def last001 : Slice := ⟨72468,⟨-140466,507616,2252310,9115599⟩,⟨-263619,18301,1,320479⟩,⟨-75818,43462,26462,394747⟩,⟨⟨932834,-14735,-9317,-2673099⟩,⟨-14735,996767,-2044,82354⟩,⟨-9317,-2044,998708,-116158⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000, 7500],[2500, 5000, 7500],[2500, 5000, 7500],[2500, 5000, 7500],[2500, 3750, 5000, 7500, 7812, 8125, 8750],[2500, 3750, 5000, 7500, 7812, 8125, 8750],[2500, 3750, 5000, 7500, 7812, 8125, 8750],[2500, 5000, 7500, 7812, 8125, 8750]⟩⟩
def ranges001 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank001 : scan 78 last001 ranges001 39 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
