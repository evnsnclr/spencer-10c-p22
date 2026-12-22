import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan133

namespace Spencer.Empirical.A269673

theorem price133 : chart.good P133 :=
  Cubic.Price.certify chart q133 (by decide) checkedLeft133 checkedRight133

end Spencer.Empirical.A269673
