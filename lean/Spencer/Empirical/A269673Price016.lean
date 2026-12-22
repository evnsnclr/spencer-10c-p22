import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan016

namespace Spencer.Empirical.A269673

theorem price016 : chart.good P016 :=
  Cubic.Price.certify chart q016 (by decide) checkedLeft016 checkedRight016

end Spencer.Empirical.A269673
