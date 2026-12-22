import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan085

namespace Spencer.Empirical.A269673

theorem price085 : chart.good P085 :=
  Cubic.Price.certify chart q085 (by decide) checkedLeft085 checkedRight085

end Spencer.Empirical.A269673
