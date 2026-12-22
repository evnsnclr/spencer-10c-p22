import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan184

namespace Spencer.Empirical.A269673

theorem price184 : chart.good P184 :=
  Cubic.Price.certify chart q184 (by decide) checkedLeft184 checkedRight184

end Spencer.Empirical.A269673
