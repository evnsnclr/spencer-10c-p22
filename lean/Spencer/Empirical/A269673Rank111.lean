import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 111 -/

namespace Spencer.Empirical.A269673.Check

def last111 : Slice := ⟨371026,⟨-2,118363,0,368878⟩,⟨-101975,2,277898,0⟩,⟨-12898,27746,50120,18309⟩,⟨⟨978749,-1940,83411,114485⟩,⟨-1940,999808,7352,105230⟩,⟨83411,7352,667946,-355412⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000, 7500],[5000],[5000]⟩⟩
def ranges111 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank111 : scan 8437 last111 ranges111 8281 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
