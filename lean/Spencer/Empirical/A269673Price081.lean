import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan081

namespace Spencer.Empirical.A269673

theorem price081 : chart.good P081 :=
  Cubic.Price.certify chart q081 (by decide) checkedLeft081 checkedRight081

end Spencer.Empirical.A269673
