import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan108

namespace Spencer.Empirical.A269673

theorem price108 : chart.good P108 :=
  Cubic.Price.certify chart q108 (by decide) checkedLeft108 checkedRight108

end Spencer.Empirical.A269673
