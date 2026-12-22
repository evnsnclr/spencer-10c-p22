import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan194

namespace Spencer.Empirical.A269673

theorem price194 : chart.good P194 :=
  Cubic.Price.certify chart q194 (by decide) checkedLeft194 checkedRight194

end Spencer.Empirical.A269673
