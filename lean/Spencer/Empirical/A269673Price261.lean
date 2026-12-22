import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan261

namespace Spencer.Empirical.A269673

theorem price261 : chart.good P261 :=
  Cubic.Price.certify chart q261 (by decide) checkedLeft261 checkedRight261

end Spencer.Empirical.A269673
