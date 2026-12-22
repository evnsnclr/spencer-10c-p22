import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan280

namespace Spencer.Empirical.A269673

theorem price280 : chart.good P280 :=
  Cubic.Price.certify chart q280 (by decide) checkedLeft280 checkedRight280

end Spencer.Empirical.A269673
