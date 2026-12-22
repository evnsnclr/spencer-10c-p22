import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan169

namespace Spencer.Empirical.A269673

theorem price169 : chart.good P169 :=
  Cubic.Price.certify chart q169 (by decide) checkedLeft169 checkedRight169

end Spencer.Empirical.A269673
