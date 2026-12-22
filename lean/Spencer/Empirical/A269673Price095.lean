import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan095

namespace Spencer.Empirical.A269673

theorem price095 : chart.good P095 :=
  Cubic.Price.certify chart q095 (by decide) checkedLeft095 checkedRight095

end Spencer.Empirical.A269673
