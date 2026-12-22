import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan120

namespace Spencer.Empirical.A269673

theorem price120 : chart.good P120 :=
  Cubic.Price.certify chart q120 (by decide) checkedLeft120 checkedRight120

end Spencer.Empirical.A269673
