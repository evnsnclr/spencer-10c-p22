import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan247

namespace Spencer.Empirical.A269673

theorem price247 : chart.good P247 :=
  Cubic.Price.certify chart q247 (by decide) checkedLeft247 checkedRight247

end Spencer.Empirical.A269673
