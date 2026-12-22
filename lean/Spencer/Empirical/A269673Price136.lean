import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan136

namespace Spencer.Empirical.A269673

theorem price136 : chart.good P136 :=
  Cubic.Price.certify chart q136 (by decide) checkedLeft136 checkedRight136

end Spencer.Empirical.A269673
