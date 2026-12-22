import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan314

namespace Spencer.Empirical.A269673

theorem price314 : chart.good P314 :=
  Cubic.Price.certify chart q314 (by decide) checkedLeft314 checkedRight314

end Spencer.Empirical.A269673
