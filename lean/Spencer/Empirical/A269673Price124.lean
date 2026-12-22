import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan124

namespace Spencer.Empirical.A269673

theorem price124 : chart.good P124 :=
  Cubic.Price.certify chart q124 (by decide) checkedLeft124 checkedRight124

end Spencer.Empirical.A269673
