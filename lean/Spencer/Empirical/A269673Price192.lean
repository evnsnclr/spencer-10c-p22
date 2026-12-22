import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan192

namespace Spencer.Empirical.A269673

theorem price192 : chart.good P192 :=
  Cubic.Price.certify chart q192 (by decide) checkedLeft192 checkedRight192

end Spencer.Empirical.A269673
