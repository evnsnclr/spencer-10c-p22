import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 98 -/

namespace Spencer.Empirical.A269673.Check

def last098 : Slice := ⟨524275,⟨-2,316350,0,905105⟩,⟨-189365,56988,189,283843⟩,⟨-39270,7316,195591,1⟩,⟨⟨679320,139091,124745,-293786⟩,⟨139091,916523,-15483,424941⟩,⟨124745,-15483,885926,-337928⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 7500],[2500, 5000, 6250, 6875, 7500],[5000],[5000]⟩⟩
def ranges098 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank098 : scan 6093 last098 ranges098 5937 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
