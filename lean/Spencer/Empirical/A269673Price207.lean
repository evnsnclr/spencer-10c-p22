import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan207

namespace Spencer.Empirical.A269673

theorem price207 : chart.good P207 :=
  Cubic.Price.certify chart q207 (by decide) checkedLeft207 checkedRight207

end Spencer.Empirical.A269673
