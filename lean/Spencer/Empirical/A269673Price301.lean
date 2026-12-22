import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan301

namespace Spencer.Empirical.A269673

theorem price301 : chart.good P301 :=
  Cubic.Price.certify chart q301 (by decide) checkedLeft301 checkedRight301

end Spencer.Empirical.A269673
