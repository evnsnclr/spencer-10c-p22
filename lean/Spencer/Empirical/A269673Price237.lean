import Spencer.Empirical.CubicCertificate
import Spencer.Empirical.A269673Scan237

namespace Spencer.Empirical.A269673

theorem price237 : chart.good P237 :=
  Cubic.Price.certify chart q237 (by decide) checkedLeft237 checkedRight237

end Spencer.Empirical.A269673
