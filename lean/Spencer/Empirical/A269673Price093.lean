import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan093

namespace Spencer.Empirical.A269673

theorem price093 : chart.good P093 :=
  Cubic.Price.certify chart q093 (by decide) checkedLeft093 checkedRight093

end Spencer.Empirical.A269673
