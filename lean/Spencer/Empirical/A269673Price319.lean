import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan319

namespace Spencer.Empirical.A269673

theorem price319 : chart.good P319 :=
  Cubic.Price.certify chart q319 (by decide) checkedLeft319 checkedRight319

end Spencer.Empirical.A269673
