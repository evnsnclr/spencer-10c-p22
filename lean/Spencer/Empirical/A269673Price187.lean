import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan187

namespace Spencer.Empirical.A269673

theorem price187 : chart.good P187 :=
  Cubic.Price.certify chart q187 (by decide) checkedLeft187 checkedRight187

end Spencer.Empirical.A269673
