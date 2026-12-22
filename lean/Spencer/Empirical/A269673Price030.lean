import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan030

namespace Spencer.Empirical.A269673

theorem price030 : chart.good P030 :=
  Cubic.Price.certify chart q030 (by decide) checkedLeft030 checkedRight030

end Spencer.Empirical.A269673
