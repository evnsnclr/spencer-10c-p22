import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan017

namespace Spencer.Empirical.A269673

theorem price017 : chart.good P017 :=
  Cubic.Price.certify chart q017 (by decide) checkedLeft017 checkedRight017

end Spencer.Empirical.A269673
