import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan057

namespace Spencer.Empirical.A269673

theorem price057 : chart.good P057 :=
  Cubic.Price.certify chart q057 (by decide) checkedLeft057 checkedRight057

end Spencer.Empirical.A269673
