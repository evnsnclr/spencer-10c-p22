import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan110

namespace Spencer.Empirical.A269673

theorem price110 : chart.good P110 :=
  Cubic.Price.certify chart q110 (by decide) checkedLeft110 checkedRight110

end Spencer.Empirical.A269673
