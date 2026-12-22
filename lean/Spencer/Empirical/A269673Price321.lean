import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan321

namespace Spencer.Empirical.A269673

theorem price321 : chart.good P321 :=
  Cubic.Price.certify chart q321 (by decide) checkedLeft321 checkedRight321

end Spencer.Empirical.A269673
