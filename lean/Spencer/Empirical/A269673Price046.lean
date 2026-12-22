import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan046

namespace Spencer.Empirical.A269673

theorem price046 : chart.good P046 :=
  Cubic.Price.certify chart q046 (by decide) checkedLeft046 checkedRight046

end Spencer.Empirical.A269673
