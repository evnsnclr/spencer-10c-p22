import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan077

namespace Spencer.Empirical.A269673

theorem price077 : chart.good P077 :=
  Cubic.Price.certify chart q077 (by decide) checkedLeft077 checkedRight077

end Spencer.Empirical.A269673
