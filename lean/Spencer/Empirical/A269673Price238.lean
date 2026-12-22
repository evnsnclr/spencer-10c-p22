import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan238

namespace Spencer.Empirical.A269673

theorem price238 : chart.good P238 :=
  Cubic.Price.certify chart q238 (by decide) checkedLeft238 checkedRight238

end Spencer.Empirical.A269673
