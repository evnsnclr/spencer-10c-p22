import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan064

namespace Spencer.Empirical.A269673

theorem price064 : chart.good P064 :=
  Cubic.Price.certify chart q064 (by decide) checkedLeft064 checkedRight064

end Spencer.Empirical.A269673
