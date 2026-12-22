import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan189

namespace Spencer.Empirical.A269673

theorem price189 : chart.good P189 :=
  Cubic.Price.certify chart q189 (by decide) checkedLeft189 checkedRight189

end Spencer.Empirical.A269673
