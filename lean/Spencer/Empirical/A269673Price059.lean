import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan059

namespace Spencer.Empirical.A269673

theorem price059 : chart.good P059 :=
  Cubic.Price.certify chart q059 (by decide) checkedLeft059 checkedRight059

end Spencer.Empirical.A269673
