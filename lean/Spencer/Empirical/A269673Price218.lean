import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan218

namespace Spencer.Empirical.A269673

theorem price218 : chart.good P218 :=
  Cubic.Price.certify chart q218 (by decide) checkedLeft218 checkedRight218

end Spencer.Empirical.A269673
