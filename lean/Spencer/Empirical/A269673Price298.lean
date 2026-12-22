import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan298

namespace Spencer.Empirical.A269673

theorem price298 : chart.good P298 :=
  Cubic.Price.certify chart q298 (by decide) checkedLeft298 checkedRight298

end Spencer.Empirical.A269673
