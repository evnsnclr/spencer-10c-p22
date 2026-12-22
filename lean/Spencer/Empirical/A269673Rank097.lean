import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 97 -/

namespace Spencer.Empirical.A269673.Check

def last097 : Slice := ⟨539350,⟨-2,328311,0,958250⟩,⟨-194163,61211,94,310701⟩,⟨-43860,6609,222608,4⟩,⟨⟨653366,150056,119103,-314617⟩,⟨150056,912549,-20685,452716⟩,⟨119103,-20685,905936,-270009⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000],[5000],[5000],[5000, 6250, 7500],[2500, 5000, 6250, 7500],[5000],[5000]⟩⟩
def ranges097 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank097 : scan 5937 last097 ranges097 5781 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
