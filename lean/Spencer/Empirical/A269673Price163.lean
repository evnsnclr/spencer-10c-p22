import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan163

namespace Spencer.Empirical.A269673

theorem price163 : chart.good P163 :=
  Cubic.Price.certify chart q163 (by decide) checkedLeft163 checkedRight163

end Spencer.Empirical.A269673
