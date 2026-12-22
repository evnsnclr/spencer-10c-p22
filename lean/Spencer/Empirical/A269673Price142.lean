import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan142

namespace Spencer.Empirical.A269673

theorem price142 : chart.good P142 :=
  Cubic.Price.certify chart q142 (by decide) checkedLeft142 checkedRight142

end Spencer.Empirical.A269673
