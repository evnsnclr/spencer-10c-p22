import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan202

namespace Spencer.Empirical.A269673

theorem price202 : chart.good P202 :=
  Cubic.Price.certify chart q202 (by decide) checkedLeft202 checkedRight202

end Spencer.Empirical.A269673
