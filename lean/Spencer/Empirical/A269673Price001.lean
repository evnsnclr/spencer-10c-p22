import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan001

namespace Spencer.Empirical.A269673

theorem price001 : chart.good P001 :=
  Cubic.Price.certify chart q001 (by decide) checkedLeft001 checkedRight001

end Spencer.Empirical.A269673
