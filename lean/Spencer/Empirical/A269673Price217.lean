import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan217

namespace Spencer.Empirical.A269673

theorem price217 : chart.good P217 :=
  Cubic.Price.certify chart q217 (by decide) checkedLeft217 checkedRight217

end Spencer.Empirical.A269673
