import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan007

namespace Spencer.Empirical.A269673

theorem price007 : chart.good P007 :=
  Cubic.Price.certify chart q007 (by decide) checkedLeft007 checkedRight007

end Spencer.Empirical.A269673
