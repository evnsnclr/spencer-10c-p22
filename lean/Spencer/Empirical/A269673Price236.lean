import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan236

namespace Spencer.Empirical.A269673

theorem price236 : chart.good P236 :=
  Cubic.Price.certify chart q236 (by decide) checkedLeft236 checkedRight236

end Spencer.Empirical.A269673
