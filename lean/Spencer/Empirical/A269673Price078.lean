import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan078

namespace Spencer.Empirical.A269673

theorem price078 : chart.good P078 :=
  Cubic.Price.certify chart q078 (by decide) checkedLeft078 checkedRight078

end Spencer.Empirical.A269673
