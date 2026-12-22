import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan229

namespace Spencer.Empirical.A269673

theorem price229 : chart.good P229 :=
  Cubic.Price.certify chart q229 (by decide) checkedLeft229 checkedRight229

end Spencer.Empirical.A269673
