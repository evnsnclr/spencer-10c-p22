import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan243

namespace Spencer.Empirical.A269673

theorem price243 : chart.good P243 :=
  Cubic.Price.certify chart q243 (by decide) checkedLeft243 checkedRight243

end Spencer.Empirical.A269673
