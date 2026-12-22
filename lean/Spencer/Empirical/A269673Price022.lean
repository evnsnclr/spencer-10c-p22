import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan022

namespace Spencer.Empirical.A269673

theorem price022 : chart.good P022 :=
  Cubic.Price.certify chart q022 (by decide) checkedLeft022 checkedRight022

end Spencer.Empirical.A269673
