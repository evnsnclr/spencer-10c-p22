import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan115

namespace Spencer.Empirical.A269673

theorem price115 : chart.good P115 :=
  Cubic.Price.certify chart q115 (by decide) checkedLeft115 checkedRight115

end Spencer.Empirical.A269673
