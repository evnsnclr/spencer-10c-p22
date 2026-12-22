import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan279

namespace Spencer.Empirical.A269673

theorem price279 : chart.good P279 :=
  Cubic.Price.certify chart q279 (by decide) checkedLeft279 checkedRight279

end Spencer.Empirical.A269673
