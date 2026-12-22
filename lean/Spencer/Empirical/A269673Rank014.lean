import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 14 -/

namespace Spencer.Empirical.A269673.Check

def last014 : Slice := ⟨370716,⟨-135325,502853,2020541,6430052⟩,⟨-261345,25315,22,377950⟩,⟨-74366,43999,144957,382219⟩,⟨⟨673885,-66852,-52718,-2130592⟩,⟨-66852,982890,-10037,373773⟩,⟨-52718,-10037,990997,126310⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges014 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank014 : scan 546 last014 ranges014 507 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
