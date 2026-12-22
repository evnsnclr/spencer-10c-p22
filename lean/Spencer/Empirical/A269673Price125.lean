import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan125

namespace Spencer.Empirical.A269673

theorem price125 : chart.good P125 :=
  Cubic.Price.certify chart q125 (by decide) checkedLeft125 checkedRight125

end Spencer.Empirical.A269673
