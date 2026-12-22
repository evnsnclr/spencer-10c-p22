import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan188

namespace Spencer.Empirical.A269673

theorem price188 : chart.good P188 :=
  Cubic.Price.certify chart q188 (by decide) checkedLeft188 checkedRight188

end Spencer.Empirical.A269673
