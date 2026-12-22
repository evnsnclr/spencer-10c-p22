import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 2 -/

namespace Spencer.Empirical.A269673.Check

def last002 : Slice := ⟨104957,⟨-139040,502653,2253225,8899305⟩,⟨-263046,18658,1,326571⟩,⟨-74641,44178,19058,404943⟩,⟨⟨918051,-18056,-11532,-2650452⟩,⟨-18056,996022,-2541,94246⟩,⟨-11532,-2541,998377,-108985⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges002 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank002 : scan 97 last002 ranges002 78 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
