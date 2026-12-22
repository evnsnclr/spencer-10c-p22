import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan287

namespace Spencer.Empirical.A269673

theorem price287 : chart.good P287 :=
  Cubic.Price.certify chart q287 (by decide) checkedLeft287 checkedRight287

end Spencer.Empirical.A269673
