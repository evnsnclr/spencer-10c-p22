import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan272

namespace Spencer.Empirical.A269673

theorem price272 : chart.good P272 :=
  Cubic.Price.certify chart q272 (by decide) checkedLeft272 checkedRight272

end Spencer.Empirical.A269673
