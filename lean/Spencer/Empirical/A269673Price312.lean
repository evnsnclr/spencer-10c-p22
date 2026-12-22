import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan312

namespace Spencer.Empirical.A269673

theorem price312 : chart.good P312 :=
  Cubic.Price.certify chart q312 (by decide) checkedLeft312 checkedRight312

end Spencer.Empirical.A269673
