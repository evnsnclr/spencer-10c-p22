import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan075

namespace Spencer.Empirical.A269673

theorem price075 : chart.good P075 :=
  Cubic.Price.certify chart q075 (by decide) checkedLeft075 checkedRight075

end Spencer.Empirical.A269673
