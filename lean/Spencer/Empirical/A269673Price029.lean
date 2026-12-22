import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan029

namespace Spencer.Empirical.A269673

theorem price029 : chart.good P029 :=
  Cubic.Price.certify chart q029 (by decide) checkedLeft029 checkedRight029

end Spencer.Empirical.A269673
