import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan244

namespace Spencer.Empirical.A269673

theorem price244 : chart.good P244 :=
  Cubic.Price.certify chart q244 (by decide) checkedLeft244 checkedRight244

end Spencer.Empirical.A269673
