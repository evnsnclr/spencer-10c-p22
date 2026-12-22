import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan052

namespace Spencer.Empirical.A269673

theorem price052 : chart.good P052 :=
  Cubic.Price.certify chart q052 (by decide) checkedLeft052 checkedRight052

end Spencer.Empirical.A269673
