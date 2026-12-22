import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan118

namespace Spencer.Empirical.A269673

theorem price118 : chart.good P118 :=
  Cubic.Price.certify chart q118 (by decide) checkedLeft118 checkedRight118

end Spencer.Empirical.A269673
