import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan259

namespace Spencer.Empirical.A269673

theorem price259 : chart.good P259 :=
  Cubic.Price.certify chart q259 (by decide) checkedLeft259 checkedRight259

end Spencer.Empirical.A269673
