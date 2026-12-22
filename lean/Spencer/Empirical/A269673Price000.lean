import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan000

namespace Spencer.Empirical.A269673

theorem price000 : chart.good P000 :=
  Cubic.Price.certify chart q000 (by decide) checkedLeft000 checkedRight000

end Spencer.Empirical.A269673
