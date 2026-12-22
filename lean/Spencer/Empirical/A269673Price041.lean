import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan041

namespace Spencer.Empirical.A269673

theorem price041 : chart.good P041 :=
  Cubic.Price.certify chart q041 (by decide) checkedLeft041 checkedRight041

end Spencer.Empirical.A269673
