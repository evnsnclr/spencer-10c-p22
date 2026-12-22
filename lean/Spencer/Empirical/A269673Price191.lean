import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan191

namespace Spencer.Empirical.A269673

theorem price191 : chart.good P191 :=
  Cubic.Price.certify chart q191 (by decide) checkedLeft191 checkedRight191

end Spencer.Empirical.A269673
