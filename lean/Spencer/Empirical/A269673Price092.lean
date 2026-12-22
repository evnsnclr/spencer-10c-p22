import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan092

namespace Spencer.Empirical.A269673

theorem price092 : chart.good P092 :=
  Cubic.Price.certify chart q092 (by decide) checkedLeft092 checkedRight092

end Spencer.Empirical.A269673
