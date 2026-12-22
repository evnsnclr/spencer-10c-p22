import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan216

namespace Spencer.Empirical.A269673

theorem price216 : chart.good P216 :=
  Cubic.Price.certify chart q216 (by decide) checkedLeft216 checkedRight216

end Spencer.Empirical.A269673
