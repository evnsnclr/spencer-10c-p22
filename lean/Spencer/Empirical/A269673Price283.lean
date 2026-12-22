import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan283

namespace Spencer.Empirical.A269673

theorem price283 : chart.good P283 :=
  Cubic.Price.certify chart q283 (by decide) checkedLeft283 checkedRight283

end Spencer.Empirical.A269673
