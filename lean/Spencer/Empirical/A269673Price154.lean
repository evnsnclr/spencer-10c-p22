import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan154

namespace Spencer.Empirical.A269673

theorem price154 : chart.good P154 :=
  Cubic.Price.certify chart q154 (by decide) checkedLeft154 checkedRight154

end Spencer.Empirical.A269673
