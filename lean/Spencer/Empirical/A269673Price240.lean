import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan240

namespace Spencer.Empirical.A269673

theorem price240 : chart.good P240 :=
  Cubic.Price.certify chart q240 (by decide) checkedLeft240 checkedRight240

end Spencer.Empirical.A269673
