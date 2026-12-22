import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan275

namespace Spencer.Empirical.A269673

theorem price275 : chart.good P275 :=
  Cubic.Price.certify chart q275 (by decide) checkedLeft275 checkedRight275

end Spencer.Empirical.A269673
