import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan246

namespace Spencer.Empirical.A269673

theorem price246 : chart.good P246 :=
  Cubic.Price.certify chart q246 (by decide) checkedLeft246 checkedRight246

end Spencer.Empirical.A269673
