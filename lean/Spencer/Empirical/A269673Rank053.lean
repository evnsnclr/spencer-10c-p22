import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 53 -/

namespace Spencer.Empirical.A269673.Check

def last053 : Slice := ⟨907676,⟨-43036,430912,306364,1614378⟩,⟨-259079,77834,10,554093⟩,⟨-75195,72951,502965,519333⟩,⟨⟨282322,90472,123525,-475860⟩,⟨90472,897335,-76397,907180⟩,⟨123525,-76397,938027,538815⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[5000, 6250, 6875, 7187, 7500],[5000, 7500],[5000, 6250, 7500],[5000, 7500]⟩⟩
def ranges053 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank053 : scan 3593 last053 ranges053 3554 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
