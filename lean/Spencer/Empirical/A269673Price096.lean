import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan096

namespace Spencer.Empirical.A269673

theorem price096 : chart.good P096 :=
  Cubic.Price.certify chart q096 (by decide) checkedLeft096 checkedRight096

end Spencer.Empirical.A269673
