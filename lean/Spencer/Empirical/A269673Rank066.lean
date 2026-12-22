import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 66 -/

namespace Spencer.Empirical.A269673.Check

def last066 : Slice := ⟨887367,⟨-30540,420396,206986,1446340⟩,⟨-254127,77511,22,525365⟩,⟨-74662,66390,475310,449942⟩,⟨⟨301896,105170,128982,-421644⟩,⟨105170,883503,-69386,851388⟩,⟨128982,-69386,951376,476789⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges066 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank066 : scan 3886 last066 ranges066 3867 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
