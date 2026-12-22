import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan143

namespace Spencer.Empirical.A269673

theorem price143 : chart.good P143 :=
  Cubic.Price.certify chart q143 (by decide) checkedLeft143 checkedRight143

end Spencer.Empirical.A269673
