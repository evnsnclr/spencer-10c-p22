import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan038

namespace Spencer.Empirical.A269673

theorem price038 : chart.good P038 :=
  Cubic.Price.certify chart q038 (by decide) checkedLeft038 checkedRight038

end Spencer.Empirical.A269673
