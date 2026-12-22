import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan104

namespace Spencer.Empirical.A269673

theorem price104 : chart.good P104 :=
  Cubic.Price.certify chart q104 (by decide) checkedLeft104 checkedRight104

end Spencer.Empirical.A269673
