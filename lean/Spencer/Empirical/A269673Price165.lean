import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan165

namespace Spencer.Empirical.A269673

theorem price165 : chart.good P165 :=
  Cubic.Price.certify chart q165 (by decide) checkedLeft165 checkedRight165

end Spencer.Empirical.A269673
