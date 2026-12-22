import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan011

namespace Spencer.Empirical.A269673

theorem price011 : chart.good P011 :=
  Cubic.Price.certify chart q011 (by decide) checkedLeft011 checkedRight011

end Spencer.Empirical.A269673
