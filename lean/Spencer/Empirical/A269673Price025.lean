import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan025

namespace Spencer.Empirical.A269673

theorem price025 : chart.good P025 :=
  Cubic.Price.certify chart q025 (by decide) checkedLeft025 checkedRight025

end Spencer.Empirical.A269673
