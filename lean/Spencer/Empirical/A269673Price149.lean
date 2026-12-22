import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan149

namespace Spencer.Empirical.A269673

theorem price149 : chart.good P149 :=
  Cubic.Price.certify chart q149 (by decide) checkedLeft149 checkedRight149

end Spencer.Empirical.A269673
