import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan051

namespace Spencer.Empirical.A269673

theorem price051 : chart.good P051 :=
  Cubic.Price.certify chart q051 (by decide) checkedLeft051 checkedRight051

end Spencer.Empirical.A269673
