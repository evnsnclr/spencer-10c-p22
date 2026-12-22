import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan061

namespace Spencer.Empirical.A269673

theorem price061 : chart.good P061 :=
  Cubic.Price.certify chart q061 (by decide) checkedLeft061 checkedRight061

end Spencer.Empirical.A269673
