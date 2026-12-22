import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan070

namespace Spencer.Empirical.A269673

theorem price070 : chart.good P070 :=
  Cubic.Price.certify chart q070 (by decide) checkedLeft070 checkedRight070

end Spencer.Empirical.A269673
