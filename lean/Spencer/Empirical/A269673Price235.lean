import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan235

namespace Spencer.Empirical.A269673

theorem price235 : chart.good P235 :=
  Cubic.Price.certify chart q235 (by decide) checkedLeft235 checkedRight235

end Spencer.Empirical.A269673
