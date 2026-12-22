import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan285

namespace Spencer.Empirical.A269673

theorem price285 : chart.good P285 :=
  Cubic.Price.certify chart q285 (by decide) checkedLeft285 checkedRight285

end Spencer.Empirical.A269673
