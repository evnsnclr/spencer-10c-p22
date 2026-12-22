import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan231

namespace Spencer.Empirical.A269673

theorem price231 : chart.good P231 :=
  Cubic.Price.certify chart q231 (by decide) checkedLeft231 checkedRight231

end Spencer.Empirical.A269673
