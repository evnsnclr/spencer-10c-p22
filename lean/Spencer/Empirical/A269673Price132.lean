import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan132

namespace Spencer.Empirical.A269673

theorem price132 : chart.good P132 :=
  Cubic.Price.certify chart q132 (by decide) checkedLeft132 checkedRight132

end Spencer.Empirical.A269673
