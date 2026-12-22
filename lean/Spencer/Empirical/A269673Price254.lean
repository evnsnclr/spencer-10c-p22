import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan254

namespace Spencer.Empirical.A269673

theorem price254 : chart.good P254 :=
  Cubic.Price.certify chart q254 (by decide) checkedLeft254 checkedRight254

end Spencer.Empirical.A269673
