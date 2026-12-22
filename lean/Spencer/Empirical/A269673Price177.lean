import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan177

namespace Spencer.Empirical.A269673

theorem price177 : chart.good P177 :=
  Cubic.Price.certify chart q177 (by decide) checkedLeft177 checkedRight177

end Spencer.Empirical.A269673
