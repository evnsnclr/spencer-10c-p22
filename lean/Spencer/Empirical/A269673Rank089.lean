import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 89 -/

namespace Spencer.Empirical.A269673.Check

def last089 : Slice := ⟨693725,⟨-2,380881,0,1133153⟩,⟨-224147,75156,10,430921⟩,⟨-63975,31299,366780,172383⟩,⟨⟨462377,162721,112404,-339842⟩,⟨162721,886948,-51627,658962⟩,⟨112404,-51627,971641,119313⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 6250, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges089 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank089 : scan 5000 last089 ranges089 4921 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
