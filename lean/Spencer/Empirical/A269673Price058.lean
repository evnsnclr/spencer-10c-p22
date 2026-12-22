import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan058

namespace Spencer.Empirical.A269673

theorem price058 : chart.good P058 :=
  Cubic.Price.certify chart q058 (by decide) checkedLeft058 checkedRight058

end Spencer.Empirical.A269673
