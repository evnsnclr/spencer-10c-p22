import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan054

namespace Spencer.Empirical.A269673

theorem price054 : chart.good P054 :=
  Cubic.Price.certify chart q054 (by decide) checkedLeft054 checkedRight054

end Spencer.Empirical.A269673
