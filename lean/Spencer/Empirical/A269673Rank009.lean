import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 9 -/

namespace Spencer.Empirical.A269673.Check

def last009 : Slice := ⟨268706,⟨-134794,495434,2164623,7324217⟩,⟨-261230,23081,94,370618⟩,⟨-72752,46827,48827,431616⟩,⟨⟨759356,-54281,-37815,-2350007⟩,⟨-54281,987756,-8530,271716⟩,⟨-37815,-8530,994058,-63770⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges009 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank009 : scan 351 last009 ranges009 312 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
