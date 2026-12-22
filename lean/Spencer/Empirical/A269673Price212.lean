import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan212

namespace Spencer.Empirical.A269673

theorem price212 : chart.good P212 :=
  Cubic.Price.certify chart q212 (by decide) checkedLeft212 checkedRight212

end Spencer.Empirical.A269673
