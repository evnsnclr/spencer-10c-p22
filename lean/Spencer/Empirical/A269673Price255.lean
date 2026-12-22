import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan255

namespace Spencer.Empirical.A269673

theorem price255 : chart.good P255 :=
  Cubic.Price.certify chart q255 (by decide) checkedLeft255 checkedRight255

end Spencer.Empirical.A269673
