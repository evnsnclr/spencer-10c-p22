import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan068

namespace Spencer.Empirical.A269673

theorem price068 : chart.good P068 :=
  Cubic.Price.certify chart q068 (by decide) checkedLeft068 checkedRight068

end Spencer.Empirical.A269673
