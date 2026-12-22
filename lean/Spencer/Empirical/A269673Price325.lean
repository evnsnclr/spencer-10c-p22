import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan325

namespace Spencer.Empirical.A269673

theorem price325 : chart.good P325 :=
  Cubic.Price.certify chart q325 (by decide) checkedLeft325 checkedRight325

end Spencer.Empirical.A269673
