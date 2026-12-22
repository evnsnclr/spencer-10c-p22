import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan106

namespace Spencer.Empirical.A269673

theorem price106 : chart.good P106 :=
  Cubic.Price.certify chart q106 (by decide) checkedLeft106 checkedRight106

end Spencer.Empirical.A269673
