import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan262

namespace Spencer.Empirical.A269673

theorem price262 : chart.good P262 :=
  Cubic.Price.certify chart q262 (by decide) checkedLeft262 checkedRight262

end Spencer.Empirical.A269673
