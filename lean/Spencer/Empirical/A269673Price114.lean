import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan114

namespace Spencer.Empirical.A269673

theorem price114 : chart.good P114 :=
  Cubic.Price.certify chart q114 (by decide) checkedLeft114 checkedRight114

end Spencer.Empirical.A269673
