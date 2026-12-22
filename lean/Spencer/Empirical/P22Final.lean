import Spencer.Empirical.P22Link
import Spencer.Empirical.P21Final

namespace Spencer.Empirical.A269673.P22
theorem upper : Problem10c.C ≤ 269668845/100000000 :=
  reduce_to_checks rank prices Offset.P19.checkedTable.priceBounds Harmonic.S1130.grid
#print axioms upper
end Spencer.Empirical.A269673.P22
