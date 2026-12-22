import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan107

namespace Spencer.Empirical.A269673

theorem price107 : chart.good P107 :=
  Cubic.Price.certify chart q107 (by decide) checkedLeft107 checkedRight107

end Spencer.Empirical.A269673
