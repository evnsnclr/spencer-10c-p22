import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan227

namespace Spencer.Empirical.A269673

theorem price227 : chart.good P227 :=
  Cubic.Price.certify chart q227 (by decide) checkedLeft227 checkedRight227

end Spencer.Empirical.A269673
