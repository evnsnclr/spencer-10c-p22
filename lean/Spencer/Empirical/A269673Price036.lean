import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan036

namespace Spencer.Empirical.A269673

theorem price036 : chart.good P036 :=
  Cubic.Price.certify chart q036 (by decide) checkedLeft036 checkedRight036

end Spencer.Empirical.A269673
