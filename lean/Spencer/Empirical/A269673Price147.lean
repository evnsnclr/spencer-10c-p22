import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan147

namespace Spencer.Empirical.A269673

theorem price147 : chart.good P147 :=
  Cubic.Price.certify chart q147 (by decide) checkedLeft147 checkedRight147

end Spencer.Empirical.A269673
