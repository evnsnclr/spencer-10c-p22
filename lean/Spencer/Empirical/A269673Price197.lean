import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan197

namespace Spencer.Empirical.A269673

theorem price197 : chart.good P197 :=
  Cubic.Price.certify chart q197 (by decide) checkedLeft197 checkedRight197

end Spencer.Empirical.A269673
