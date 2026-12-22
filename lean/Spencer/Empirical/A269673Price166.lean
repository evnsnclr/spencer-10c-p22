import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan166

namespace Spencer.Empirical.A269673

theorem price166 : chart.good P166 :=
  Cubic.Price.certify chart q166 (by decide) checkedLeft166 checkedRight166

end Spencer.Empirical.A269673
