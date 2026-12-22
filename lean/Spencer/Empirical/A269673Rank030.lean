import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 30 -/

namespace Spencer.Empirical.A269673.Check

def last030 : Slice := ⟨687808,⟨-106336,516626,1094839,3748319⟩,⟨-263195,57368,0,590649⟩,⟨-77621,60188,742433,557742⟩,⟨⟨381927,-776,8559,-1160728⟩,⟨-776,967882,-18107,1000373⟩,⟨8559,-18107,979401,419717⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges030 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank030 : scan 1796 last030 ranges030 1718 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
