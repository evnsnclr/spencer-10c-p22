import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan031

namespace Spencer.Empirical.A269673

theorem price031 : chart.good P031 :=
  Cubic.Price.certify chart q031 (by decide) checkedLeft031 checkedRight031

end Spencer.Empirical.A269673
