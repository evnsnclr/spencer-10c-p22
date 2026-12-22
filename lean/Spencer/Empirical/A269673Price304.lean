import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan304

namespace Spencer.Empirical.A269673

theorem price304 : chart.good P304 :=
  Cubic.Price.certify chart q304 (by decide) checkedLeft304 checkedRight304

end Spencer.Empirical.A269673
