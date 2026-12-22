import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan269

namespace Spencer.Empirical.A269673

theorem price269 : chart.good P269 :=
  Cubic.Price.certify chart q269 (by decide) checkedLeft269 checkedRight269

end Spencer.Empirical.A269673
