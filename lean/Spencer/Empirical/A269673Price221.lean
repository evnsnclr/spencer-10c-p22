import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan221

namespace Spencer.Empirical.A269673

theorem price221 : chart.good P221 :=
  Cubic.Price.certify chart q221 (by decide) checkedLeft221 checkedRight221

end Spencer.Empirical.A269673
