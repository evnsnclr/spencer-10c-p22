import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan091

namespace Spencer.Empirical.A269673

theorem price091 : chart.good P091 :=
  Cubic.Price.certify chart q091 (by decide) checkedLeft091 checkedRight091

end Spencer.Empirical.A269673
