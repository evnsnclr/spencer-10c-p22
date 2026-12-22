import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 39 -/

namespace Spencer.Empirical.A269673.Check

def last039 : Slice := ⟨852354,⟨-76650,469576,640080,2405546⟩,⟨-263977,75936,94,634119⟩,⟨-75000,77207,625608,637953⟩,⟨⟨301975,63803,95260,-717331⟩,⟨63803,936862,-53936,1032772⟩,⟨95260,-53936,951303,583232⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000, 7500],[5000, 6250, 7500]⟩⟩
def ranges039 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank039 : scan 2734 last039 ranges039 2656 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
