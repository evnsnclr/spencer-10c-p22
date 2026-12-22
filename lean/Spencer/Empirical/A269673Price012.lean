import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan012

namespace Spencer.Empirical.A269673

theorem price012 : chart.good P012 :=
  Cubic.Price.certify chart q012 (by decide) checkedLeft012 checkedRight012

end Spencer.Empirical.A269673
