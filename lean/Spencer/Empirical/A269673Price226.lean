import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan226

namespace Spencer.Empirical.A269673

theorem price226 : chart.good P226 :=
  Cubic.Price.certify chart q226 (by decide) checkedLeft226 checkedRight226

end Spencer.Empirical.A269673
