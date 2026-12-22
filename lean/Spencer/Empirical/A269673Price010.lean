import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan010

namespace Spencer.Empirical.A269673

theorem price010 : chart.good P010 :=
  Cubic.Price.certify chart q010 (by decide) checkedLeft010 checkedRight010

end Spencer.Empirical.A269673
