import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan032

namespace Spencer.Empirical.A269673

theorem price032 : chart.good P032 :=
  Cubic.Price.certify chart q032 (by decide) checkedLeft032 checkedRight032

end Spencer.Empirical.A269673
