import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan323

namespace Spencer.Empirical.A269673

theorem price323 : chart.good P323 :=
  Cubic.Price.certify chart q323 (by decide) checkedLeft323 checkedRight323

end Spencer.Empirical.A269673
