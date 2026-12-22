import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan263

namespace Spencer.Empirical.A269673

theorem price263 : chart.good P263 :=
  Cubic.Price.certify chart q263 (by decide) checkedLeft263 checkedRight263

end Spencer.Empirical.A269673
