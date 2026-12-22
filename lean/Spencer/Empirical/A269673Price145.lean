import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan145

namespace Spencer.Empirical.A269673

theorem price145 : chart.good P145 :=
  Cubic.Price.certify chart q145 (by decide) checkedLeft145 checkedRight145

end Spencer.Empirical.A269673
