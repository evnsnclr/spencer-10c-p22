import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan253

namespace Spencer.Empirical.A269673

theorem price253 : chart.good P253 :=
  Cubic.Price.certify chart q253 (by decide) checkedLeft253 checkedRight253

end Spencer.Empirical.A269673
