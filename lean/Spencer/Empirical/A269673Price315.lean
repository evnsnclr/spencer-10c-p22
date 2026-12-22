import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan315

namespace Spencer.Empirical.A269673

theorem price315 : chart.good P315 :=
  Cubic.Price.certify chart q315 (by decide) checkedLeft315 checkedRight315

end Spencer.Empirical.A269673
