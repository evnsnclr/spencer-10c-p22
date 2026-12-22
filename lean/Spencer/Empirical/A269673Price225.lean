import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan225

namespace Spencer.Empirical.A269673

theorem price225 : chart.good P225 :=
  Cubic.Price.certify chart q225 (by decide) checkedLeft225 checkedRight225

end Spencer.Empirical.A269673
