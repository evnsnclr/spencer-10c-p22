import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan196

namespace Spencer.Empirical.A269673

theorem price196 : chart.good P196 :=
  Cubic.Price.certify chart q196 (by decide) checkedLeft196 checkedRight196

end Spencer.Empirical.A269673
