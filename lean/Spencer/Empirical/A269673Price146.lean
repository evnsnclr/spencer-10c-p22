import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan146

namespace Spencer.Empirical.A269673

theorem price146 : chart.good P146 :=
  Cubic.Price.certify chart q146 (by decide) checkedLeft146 checkedRight146

end Spencer.Empirical.A269673
