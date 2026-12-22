import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan128

namespace Spencer.Empirical.A269673

theorem price128 : chart.good P128 :=
  Cubic.Price.certify chart q128 (by decide) checkedLeft128 checkedRight128

end Spencer.Empirical.A269673
