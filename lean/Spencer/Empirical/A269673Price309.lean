import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan309

namespace Spencer.Empirical.A269673

theorem price309 : chart.good P309 :=
  Cubic.Price.certify chart q309 (by decide) checkedLeft309 checkedRight309

end Spencer.Empirical.A269673
