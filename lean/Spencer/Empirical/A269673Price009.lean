import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan009

namespace Spencer.Empirical.A269673

theorem price009 : chart.good P009 :=
  Cubic.Price.certify chart q009 (by decide) checkedLeft009 checkedRight009

end Spencer.Empirical.A269673
