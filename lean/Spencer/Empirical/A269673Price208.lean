import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan208

namespace Spencer.Empirical.A269673

theorem price208 : chart.good P208 :=
  Cubic.Price.certify chart q208 (by decide) checkedLeft208 checkedRight208

end Spencer.Empirical.A269673
