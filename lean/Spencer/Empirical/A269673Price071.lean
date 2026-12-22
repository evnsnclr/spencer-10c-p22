import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan071

namespace Spencer.Empirical.A269673

theorem price071 : chart.good P071 :=
  Cubic.Price.certify chart q071 (by decide) checkedLeft071 checkedRight071

end Spencer.Empirical.A269673
