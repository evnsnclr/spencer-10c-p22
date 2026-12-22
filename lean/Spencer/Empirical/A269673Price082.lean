import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan082

namespace Spencer.Empirical.A269673

theorem price082 : chart.good P082 :=
  Cubic.Price.certify chart q082 (by decide) checkedLeft082 checkedRight082

end Spencer.Empirical.A269673
