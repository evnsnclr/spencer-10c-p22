import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan176

namespace Spencer.Empirical.A269673

theorem price176 : chart.good P176 :=
  Cubic.Price.certify chart q176 (by decide) checkedLeft176 checkedRight176

end Spencer.Empirical.A269673
