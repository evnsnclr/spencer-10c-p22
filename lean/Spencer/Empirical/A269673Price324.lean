import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan324

namespace Spencer.Empirical.A269673

theorem price324 : chart.good P324 :=
  Cubic.Price.certify chart q324 (by decide) checkedLeft324 checkedRight324

end Spencer.Empirical.A269673
