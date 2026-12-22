import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan094

namespace Spencer.Empirical.A269673

theorem price094 : chart.good P094 :=
  Cubic.Price.certify chart q094 (by decide) checkedLeft094 checkedRight094

end Spencer.Empirical.A269673
