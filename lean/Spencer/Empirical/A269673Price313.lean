import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan313

namespace Spencer.Empirical.A269673

theorem price313 : chart.good P313 :=
  Cubic.Price.certify chart q313 (by decide) checkedLeft313 checkedRight313

end Spencer.Empirical.A269673
