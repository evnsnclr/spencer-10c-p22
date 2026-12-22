import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 12 -/

namespace Spencer.Empirical.A269673.Check

def last012 : Slice := ⟨333143,⟨-135502,499305,2081660,6767271⟩,⟨-261226,24553,22,377163⟩,⟨-73592,45468,118635,406734⟩,⟨⟨704360,-64035,-46232,-2214370⟩,⟨-64035,985196,-9764,354189⟩,⟨-46232,-9764,992602,23937⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges012 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank012 : scan 468 last012 ranges012 429 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
