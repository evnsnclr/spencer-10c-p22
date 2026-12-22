import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan175

namespace Spencer.Empirical.A269673

theorem price175 : chart.good P175 :=
  Cubic.Price.certify chart q175 (by decide) checkedLeft175 checkedRight175

end Spencer.Empirical.A269673
