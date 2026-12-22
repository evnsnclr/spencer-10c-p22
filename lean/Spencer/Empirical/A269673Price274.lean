import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan274

namespace Spencer.Empirical.A269673

theorem price274 : chart.good P274 :=
  Cubic.Price.certify chart q274 (by decide) checkedLeft274 checkedRight274

end Spencer.Empirical.A269673
