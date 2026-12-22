import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan159

namespace Spencer.Empirical.A269673

theorem price159 : chart.good P159 :=
  Cubic.Price.certify chart q159 (by decide) checkedLeft159 checkedRight159

end Spencer.Empirical.A269673
