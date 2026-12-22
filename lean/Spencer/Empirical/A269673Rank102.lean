import Spencer.Empirical.A269673RankScan

/-! # Matrix and support arithmetic on strip 102 -/

namespace Spencer.Empirical.A269673.Check

def last102 : Slice := ⟨492463,⟨-2,262942,0,774000⟩,⟨-172390,37130,128744,172016⟩,⟨-36139,12115,167421,1⟩,⟨⟨766407,84221,142259,-134377⟩,⟨84221,950237,-17176,346465⟩,⟨142259,-17176,800824,-482137⟩⟩,[1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000],⟨[5000, 7500],[5000, 7500],[5000],[5000],[5000, 7500],[2500, 5000, 6250, 7500],[5000],[5000]⟩⟩
def ranges102 : List (ℤ × Slice) := [
]

set_option Elab.async false
set_option maxHeartbeats 600000000
set_option maxRecDepth 32000

theorem rank102 : scan 6718 last102 ranges102 6562 = true := by
  decide +kernel

end Spencer.Empirical.A269673.Check
