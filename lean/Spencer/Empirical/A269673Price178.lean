import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan178

namespace Spencer.Empirical.A269673

theorem price178 : chart.good P178 :=
  Cubic.Price.certify chart q178 (by decide) checkedLeft178 checkedRight178

end Spencer.Empirical.A269673
