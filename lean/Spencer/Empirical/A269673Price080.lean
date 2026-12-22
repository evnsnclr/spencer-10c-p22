import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan080

namespace Spencer.Empirical.A269673

theorem price080 : chart.good P080 :=
  Cubic.Price.certify chart q080 (by decide) checkedLeft080 checkedRight080

end Spencer.Empirical.A269673
