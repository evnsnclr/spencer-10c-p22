import Spencer.Harmonic.Verified
open Set
noncomputable section
namespace Spencer.Harmonic.S1130
set_option maxHeartbeats 2000000

namespace Pair23
def m : Node := ⟨2520,-235,460,1693127917012063123⟩
def n : Node := ⟨2620,-418,460,1774618073925130508⟩

variable {γ : ℝ}
theorem checked (hg : Range γ) (vm : Verified m) (vn : Verified n) :
    (rule γ).Panel bands 0.3964 m.T m.t n.T n.t m.η m.H n.H := by
  apply panel hg m n vm vn <;>
    norm_num [m,n,Node.T,Node.t,Node.η,Node.H,I.S,mem_Icc,margin,max_def]

theorem joined (hg : Range γ) (vm : Verified m) (vn : Verified n) :
    (rule γ).OnRange m.t n.t := by
  apply (checked hg vm vn).onRange (b:=0.1983) (d:=-0.786) (regular γ hg.pos) bands_cover
  intro t ht
  exact quadratic (ht.2.trans (by norm_num [n,Node.t]))

end Pair23
end Spencer.Harmonic.S1130
