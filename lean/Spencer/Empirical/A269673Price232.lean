import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan232

namespace Spencer.Empirical.A269673

theorem price232 : chart.good P232 :=
  Cubic.Price.certify chart q232 (by decide) checkedLeft232 checkedRight232

end Spencer.Empirical.A269673
