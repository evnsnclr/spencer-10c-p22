import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan003

namespace Spencer.Empirical.A269673

theorem price003 : chart.good P003 :=
  Cubic.Price.certify chart q003 (by decide) checkedLeft003 checkedRight003

end Spencer.Empirical.A269673
