import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan105

namespace Spencer.Empirical.A269673

theorem price105 : chart.good P105 :=
  Cubic.Price.certify chart q105 (by decide) checkedLeft105 checkedRight105

end Spencer.Empirical.A269673
