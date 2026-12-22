import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 31 -/

namespace Spencer.Empirical.A269673.Check

def last031 : Slice := ⟨702595,⟨-103932,513613,1049492,3601454⟩,⟨-263291,59966,46,605521⟩,⟨-77359,62326,733945,574788⟩,⟨⟨369084,4390,16510,-1112067⟩,⟨4390,967400,-19887,1018568⟩,⟨16510,-19887,978693,419052⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000],[5000],[5000],[5000],[2500, 5000, 7500],[2500, 5000, 7500],[5000, 7500],[5000, 7500]⟩⟩
def ranges031 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank031 : scan 1875 last031 ranges031 1796 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
