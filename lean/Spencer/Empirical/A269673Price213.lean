import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan213

namespace Spencer.Empirical.A269673

theorem price213 : chart.good P213 :=
  Cubic.Price.certify chart q213 (by decide) checkedLeft213 checkedRight213

end Spencer.Empirical.A269673
