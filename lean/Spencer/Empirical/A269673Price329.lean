import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan329

namespace Spencer.Empirical.A269673

theorem price329 : chart.good P329 :=
  Cubic.Price.certify chart q329 (by decide) checkedLeft329 checkedRight329

end Spencer.Empirical.A269673
