import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan162

namespace Spencer.Empirical.A269673

theorem price162 : chart.good P162 :=
  Cubic.Price.certify chart q162 (by decide) checkedLeft162 checkedRight162

end Spencer.Empirical.A269673
