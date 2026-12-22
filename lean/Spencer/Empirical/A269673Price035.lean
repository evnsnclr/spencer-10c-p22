import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan035

namespace Spencer.Empirical.A269673

theorem price035 : chart.good P035 :=
  Cubic.Price.certify chart q035 (by decide) checkedLeft035 checkedRight035

end Spencer.Empirical.A269673
