import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan219

namespace Spencer.Empirical.A269673

theorem price219 : chart.good P219 :=
  Cubic.Price.certify chart q219 (by decide) checkedLeft219 checkedRight219

end Spencer.Empirical.A269673
