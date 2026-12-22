import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan256

namespace Spencer.Empirical.A269673

theorem price256 : chart.good P256 :=
  Cubic.Price.certify chart q256 (by decide) checkedLeft256 checkedRight256

end Spencer.Empirical.A269673
