import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan271

namespace Spencer.Empirical.A269673

theorem price271 : chart.good P271 :=
  Cubic.Price.certify chart q271 (by decide) checkedLeft271 checkedRight271

end Spencer.Empirical.A269673
