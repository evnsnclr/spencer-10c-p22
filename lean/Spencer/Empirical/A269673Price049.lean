import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan049

namespace Spencer.Empirical.A269673

theorem price049 : chart.good P049 :=
  Cubic.Price.certify chart q049 (by decide) checkedLeft049 checkedRight049

end Spencer.Empirical.A269673
