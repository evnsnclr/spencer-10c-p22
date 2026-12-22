import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan060

namespace Spencer.Empirical.A269673

theorem price060 : chart.good P060 :=
  Cubic.Price.certify chart q060 (by decide) checkedLeft060 checkedRight060

end Spencer.Empirical.A269673
