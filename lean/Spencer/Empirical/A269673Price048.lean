import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan048

namespace Spencer.Empirical.A269673

theorem price048 : chart.good P048 :=
  Cubic.Price.certify chart q048 (by decide) checkedLeft048 checkedRight048

end Spencer.Empirical.A269673
