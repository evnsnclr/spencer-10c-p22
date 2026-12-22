import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan245

namespace Spencer.Empirical.A269673

theorem price245 : chart.good P245 :=
  Cubic.Price.certify chart q245 (by decide) checkedLeft245 checkedRight245

end Spencer.Empirical.A269673
