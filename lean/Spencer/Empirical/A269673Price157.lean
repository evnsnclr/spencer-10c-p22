import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan157

namespace Spencer.Empirical.A269673

theorem price157 : chart.good P157 :=
  Cubic.Price.certify chart q157 (by decide) checkedLeft157 checkedRight157

end Spencer.Empirical.A269673
