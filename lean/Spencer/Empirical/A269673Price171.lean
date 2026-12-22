import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan171

namespace Spencer.Empirical.A269673

theorem price171 : chart.good P171 :=
  Cubic.Price.certify chart q171 (by decide) checkedLeft171 checkedRight171

end Spencer.Empirical.A269673
