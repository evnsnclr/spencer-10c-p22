import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan330

namespace Spencer.Empirical.A269673

theorem price330 : chart.good P330 :=
  Cubic.Price.certify chart q330 (by decide) checkedLeft330 checkedRight330

end Spencer.Empirical.A269673
