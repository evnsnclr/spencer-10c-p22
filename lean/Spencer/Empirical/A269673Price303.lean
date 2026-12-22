import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan303

namespace Spencer.Empirical.A269673

theorem price303 : chart.good P303 :=
  Cubic.Price.certify chart q303 (by decide) checkedLeft303 checkedRight303

end Spencer.Empirical.A269673
