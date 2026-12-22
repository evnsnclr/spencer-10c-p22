import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan265

namespace Spencer.Empirical.A269673

theorem price265 : chart.good P265 :=
  Cubic.Price.certify chart q265 (by decide) checkedLeft265 checkedRight265

end Spencer.Empirical.A269673
