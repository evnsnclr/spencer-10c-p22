import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan102

namespace Spencer.Empirical.A269673

theorem price102 : chart.good P102 :=
  Cubic.Price.certify chart q102 (by decide) checkedLeft102 checkedRight102

end Spencer.Empirical.A269673
