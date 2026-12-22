import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan257

namespace Spencer.Empirical.A269673

theorem price257 : chart.good P257 :=
  Cubic.Price.certify chart q257 (by decide) checkedLeft257 checkedRight257

end Spencer.Empirical.A269673
