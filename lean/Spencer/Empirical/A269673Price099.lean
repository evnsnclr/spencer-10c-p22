import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan099

namespace Spencer.Empirical.A269673

theorem price099 : chart.good P099 :=
  Cubic.Price.certify chart q099 (by decide) checkedLeft099 checkedRight099

end Spencer.Empirical.A269673
