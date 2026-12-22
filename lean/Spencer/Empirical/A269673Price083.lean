import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan083

namespace Spencer.Empirical.A269673

theorem price083 : chart.good P083 :=
  Cubic.Price.certify chart q083 (by decide) checkedLeft083 checkedRight083

end Spencer.Empirical.A269673
