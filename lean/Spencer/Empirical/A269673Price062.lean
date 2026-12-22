import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan062

namespace Spencer.Empirical.A269673

theorem price062 : chart.good P062 :=
  Cubic.Price.certify chart q062 (by decide) checkedLeft062 checkedRight062

end Spencer.Empirical.A269673
