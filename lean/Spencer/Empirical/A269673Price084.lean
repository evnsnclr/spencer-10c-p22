import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan084

namespace Spencer.Empirical.A269673

theorem price084 : chart.good P084 :=
  Cubic.Price.certify chart q084 (by decide) checkedLeft084 checkedRight084

end Spencer.Empirical.A269673
