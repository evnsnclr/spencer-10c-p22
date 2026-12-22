import Spencer.Empirical.P21Link
import Spencer.Offset.P19Table
namespace Spencer.Empirical.A269673
open Spencer.Offset
theorem reduction
    (hr : Wide.Rank lo (59/200) σ σp h hz hzz g gz gzz j jz jzz p pz pzz)
    (hp : Wide.Prices lo (59/200) L Lp h hv hz hzz g gv gz gzz j jv jz jzz p pv pz pzz)
    (table : P19.Table) (grid : Harmonic.S1130.GridProof) :
    Problem10c.C ≤ 269673/100000 :=
  reduce_to_checks hr hp table.priceBounds grid
#print axioms reduction
end Spencer.Empirical.A269673
