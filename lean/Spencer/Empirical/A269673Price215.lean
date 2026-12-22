import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan215

namespace Spencer.Empirical.A269673

theorem price215 : chart.good P215 :=
  Cubic.Price.certify chart q215 (by decide) checkedLeft215 checkedRight215

end Spencer.Empirical.A269673
