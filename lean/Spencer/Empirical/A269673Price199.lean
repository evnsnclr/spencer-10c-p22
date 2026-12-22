import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan199

namespace Spencer.Empirical.A269673

theorem price199 : chart.good P199 :=
  Cubic.Price.certify chart q199 (by decide) checkedLeft199 checkedRight199

end Spencer.Empirical.A269673
