import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan089

namespace Spencer.Empirical.A269673

theorem price089 : chart.good P089 :=
  Cubic.Price.certify chart q089 (by decide) checkedLeft089 checkedRight089

end Spencer.Empirical.A269673
