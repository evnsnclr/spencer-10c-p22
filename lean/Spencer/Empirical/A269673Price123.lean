import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan123

namespace Spencer.Empirical.A269673

theorem price123 : chart.good P123 :=
  Cubic.Price.certify chart q123 (by decide) checkedLeft123 checkedRight123

end Spencer.Empirical.A269673
