import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan126

namespace Spencer.Empirical.A269673

theorem price126 : chart.good P126 :=
  Cubic.Price.certify chart q126 (by decide) checkedLeft126 checkedRight126

end Spencer.Empirical.A269673
