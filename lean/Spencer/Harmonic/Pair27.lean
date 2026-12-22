import Spencer.Harmonic.Verified
open Set
noncomputable section
namespace Spencer.Harmonic.S1130
set_option maxHeartbeats 2000000

namespace Pair27
def m : Node := ⟨2860,-835,471,1975735663952579648⟩
def n : Node := ⟨3000,-1088,471,2109371408565582118⟩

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

end Pair27
end Spencer.Harmonic.S1130
