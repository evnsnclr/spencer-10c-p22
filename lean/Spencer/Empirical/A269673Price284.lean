import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan284

namespace Spencer.Empirical.A269673

theorem price284 : chart.good P284 :=
  Cubic.Price.certify chart q284 (by decide) checkedLeft284 checkedRight284

end Spencer.Empirical.A269673
