import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan249

namespace Spencer.Empirical.A269673

theorem price249 : chart.good P249 :=
  Cubic.Price.certify chart q249 (by decide) checkedLeft249 checkedRight249

end Spencer.Empirical.A269673
