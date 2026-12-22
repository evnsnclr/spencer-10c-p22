import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan119

namespace Spencer.Empirical.A269673

theorem price119 : chart.good P119 :=
  Cubic.Price.certify chart q119 (by decide) checkedLeft119 checkedRight119

end Spencer.Empirical.A269673
