import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan222

namespace Spencer.Empirical.A269673

theorem price222 : chart.good P222 :=
  Cubic.Price.certify chart q222 (by decide) checkedLeft222 checkedRight222

end Spencer.Empirical.A269673
