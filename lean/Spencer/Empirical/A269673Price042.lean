import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan042

namespace Spencer.Empirical.A269673

theorem price042 : chart.good P042 :=
  Cubic.Price.certify chart q042 (by decide) checkedLeft042 checkedRight042

end Spencer.Empirical.A269673
