import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan206

namespace Spencer.Empirical.A269673

theorem price206 : chart.good P206 :=
  Cubic.Price.certify chart q206 (by decide) checkedLeft206 checkedRight206

end Spencer.Empirical.A269673
