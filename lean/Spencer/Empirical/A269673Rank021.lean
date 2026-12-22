import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 21 -/

namespace Spencer.Empirical.A269673.Check

def last021 : Slice := ⟨541648,⟨-127722,523753,1593176,5117033⟩,⟨-262498,27972,94,348892⟩,⟨-77958,39974,724027,327000⟩,⟨⟨508802,-56268,-60219,-1622766⟩,⟨-56268,976712,-5829,682198⟩,⟨-60219,-5829,987834,397322⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[2500, 5000],[2500, 5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges021 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank021 : scan 1093 last021 ranges021 1015 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
