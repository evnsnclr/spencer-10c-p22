import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan135

namespace Spencer.Empirical.A269673

theorem price135 : chart.good P135 :=
  Cubic.Price.certify chart q135 (by decide) checkedLeft135 checkedRight135

end Spencer.Empirical.A269673
