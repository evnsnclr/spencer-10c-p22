import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan170

namespace Spencer.Empirical.A269673

theorem price170 : chart.good P170 :=
  Cubic.Price.certify chart q170 (by decide) checkedLeft170 checkedRight170

end Spencer.Empirical.A269673
