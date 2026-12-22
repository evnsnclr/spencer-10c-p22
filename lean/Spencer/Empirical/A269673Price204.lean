import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan204

namespace Spencer.Empirical.A269673

theorem price204 : chart.good P204 :=
  Cubic.Price.certify chart q204 (by decide) checkedLeft204 checkedRight204

end Spencer.Empirical.A269673
