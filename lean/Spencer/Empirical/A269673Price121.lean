import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan121

namespace Spencer.Empirical.A269673

theorem price121 : chart.good P121 :=
  Cubic.Price.certify chart q121 (by decide) checkedLeft121 checkedRight121

end Spencer.Empirical.A269673
