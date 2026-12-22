import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan150

namespace Spencer.Empirical.A269673

theorem price150 : chart.good P150 :=
  Cubic.Price.certify chart q150 (by decide) checkedLeft150 checkedRight150

end Spencer.Empirical.A269673
