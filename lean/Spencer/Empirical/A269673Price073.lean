import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan073

namespace Spencer.Empirical.A269673

theorem price073 : chart.good P073 :=
  Cubic.Price.certify chart q073 (by decide) checkedLeft073 checkedRight073

end Spencer.Empirical.A269673
