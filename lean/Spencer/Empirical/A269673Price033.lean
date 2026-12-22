import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan033

namespace Spencer.Empirical.A269673

theorem price033 : chart.good P033 :=
  Cubic.Price.certify chart q033 (by decide) checkedLeft033 checkedRight033

end Spencer.Empirical.A269673
