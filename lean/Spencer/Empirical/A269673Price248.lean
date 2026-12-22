import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan248

namespace Spencer.Empirical.A269673

theorem price248 : chart.good P248 :=
  Cubic.Price.certify chart q248 (by decide) checkedLeft248 checkedRight248

end Spencer.Empirical.A269673
