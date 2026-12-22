import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan100

namespace Spencer.Empirical.A269673

theorem price100 : chart.good P100 :=
  Cubic.Price.certify chart q100 (by decide) checkedLeft100 checkedRight100

end Spencer.Empirical.A269673
