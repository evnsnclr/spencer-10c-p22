import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan004

namespace Spencer.Empirical.A269673

theorem price004 : chart.good P004 :=
  Cubic.Price.certify chart q004 (by decide) checkedLeft004 checkedRight004

end Spencer.Empirical.A269673
