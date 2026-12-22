import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan018

namespace Spencer.Empirical.A269673

theorem price018 : chart.good P018 :=
  Cubic.Price.certify chart q018 (by decide) checkedLeft018 checkedRight018

end Spencer.Empirical.A269673
