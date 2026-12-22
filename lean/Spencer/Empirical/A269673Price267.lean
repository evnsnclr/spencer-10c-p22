import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan267

namespace Spencer.Empirical.A269673

theorem price267 : chart.good P267 :=
  Cubic.Price.certify chart q267 (by decide) checkedLeft267 checkedRight267

end Spencer.Empirical.A269673
