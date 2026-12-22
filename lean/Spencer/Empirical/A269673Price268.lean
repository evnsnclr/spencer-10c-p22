import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan268

namespace Spencer.Empirical.A269673

theorem price268 : chart.good P268 :=
  Cubic.Price.certify chart q268 (by decide) checkedLeft268 checkedRight268

end Spencer.Empirical.A269673
