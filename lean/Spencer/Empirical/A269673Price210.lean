import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan210

namespace Spencer.Empirical.A269673

theorem price210 : chart.good P210 :=
  Cubic.Price.certify chart q210 (by decide) checkedLeft210 checkedRight210

end Spencer.Empirical.A269673
